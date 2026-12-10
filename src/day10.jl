using DataStructures
using Folds

const MOVES = [
    CartesianIndex(0, 1),
    CartesianIndex(0, -1),
    CartesianIndex(1, 0),
    CartesianIndex(-1, 0),
]

struct Region
    paths::Vector{CartesianIndex{2}}
    crystals::Vector{CartesianIndex{2}}
    robots::Vector{CartesianIndex{2}}
    shelters::Vector{CartesianIndex{2}}
end

function parseregion(lines::Vector{<:AbstractString})
    grid = stack(collect.(lines); dims = 1)
    paths = findall(c -> c == '.' || c=='@', grid)
    crystals = findall(c -> c == '#', grid)
    robots = findall(c -> c == '@', grid)
    shelters = findall(c -> c == 'S', grid)
    return Region(paths, crystals, robots, shelters)
end

manhattandistance(a::CartesianIndex{2}, b::CartesianIndex{2}) =
    abs(a[1] - b[1]) + abs(a[2] - b[2])

function getnumsteps1(region::Region)
    totalsteps = 0
    for robot in region.robots
        queue = PriorityQueue{CartesianIndex{2},Int}(robot => 0)
        visited = Set{CartesianIndex{2}}([robot])
        foundshelter = false
        while !foundshelter
            robot, numsteps = popfirst!(queue)
            if robot in region.shelters
                foundshelter = true
                totalsteps += numsteps
                continue
            end

            for move in MOVES
                newpos = robot + move
                if !(newpos in visited) && !(newpos in region.crystals)
                    push!(visited, newpos)
                    push!(queue, newpos => numsteps + 1)
                end
            end
        end
    end
    return totalsteps
end

function sortshelters(region::Region)
    shelters = Vector{CartesianIndex{2}}(undef, length(region.shelters))
    for (i, robot) in enumerate(region.robots)
        queue = PriorityQueue{CartesianIndex{2},Int}(robot => 0)
        visited = Set{CartesianIndex{2}}([robot])
        foundshelter = false
        while !foundshelter
            robot, numsteps = popfirst!(queue)
            if robot in region.shelters
                foundshelter = true
                shelters[i] = robot
                continue
            end

            for move in MOVES
                newpos = robot + move
                if !(newpos in visited) && !(newpos in region.crystals)
                    push!(visited, newpos)
                    push!(queue, newpos => numsteps + 1)
                end
            end
        end
    end
    return shelters
end

function getnumsteps2(region::Region)
    queue = PriorityQueue{Tuple{Vector{CartesianIndex{2}},Int},Int}((region.robots, 0) => 0)
    beststeps = DefaultDict{Vector{CartesianIndex{2}},Int}(typemax(Int), region.robots => 0)
    while !isempty(queue)
        (robots, numsteps), _ = popfirst!(queue)
        if robots == region.shelters
            return numsteps
        end

        for move in MOVES
            newrobots = deepcopy(robots)
            for i in eachindex(robots)
                newpos = newrobots[i] + move
                if !(newpos in region.crystals)
                    newrobots[i] = newpos
                end
            end
            if numsteps + 1 < beststeps[newrobots]
                beststeps[newrobots] = numsteps + 1
                astardistance = maximum(
                    i -> manhattandistance(newrobots[i], region.shelters[i]),
                    eachindex(newrobots),
                )
                push!(queue, (newrobots, numsteps + 1) => astardistance + numsteps + 1)
            end
        end
    end
end

function part1()
    lines = readlines("input/day10.txt")
    regions = Vector{Region}()
    currentregion = Vector{String}()
    for line in lines
        if line == ""
            push!(regions, parseregion(currentregion))
            currentregion = Vector{String}()
        else
            push!(currentregion, line)
        end
    end
    push!(regions, parseregion(currentregion))

    return prod(getnumsteps1, regions)
end

function part2()
    lines = readlines("input/day10.txt")
    regions = Vector{Region}()
    currentregion = Vector{String}()
    for line in lines
        if line == ""
            push!(regions, parseregion(currentregion))
            currentregion = Vector{String}()
        else
            push!(currentregion, line)
        end
    end
    push!(regions, parseregion(currentregion))
    regions = [
        Region(region.paths, region.crystals, region.robots, sortshelters(region)) for
        region in regions
    ]

    return Folds.prod(getnumsteps2, regions)
end
