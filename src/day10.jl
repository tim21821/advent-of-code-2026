using DataStructures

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

function getnumsteps(region::Region)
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

    return prod(getnumsteps, regions)
end
