function issquare(grid::Vector{Vector{Char}}, row::Int, col::Int, step::Int)
    if !checkbounds(Bool, grid, row+step) || !checkbounds(Bool, grid[row], col+step)
        return false
    end
    return grid[row][col] == '#' &&
           grid[row+step][col] == '#' &&
           grid[row][col+step] == '#' &&
           grid[row+step][col+step] == '#'
end

function issquare(treepositions::Vector{CartesianIndex{2}}, i::Int, j::Int)
    pos1 = treepositions[i]
    pos2 = treepositions[j]
    vec = pos2 - pos1
    orthovec1 = CartesianIndex(-vec[2], vec[1])
    return (
        (pos1 + orthovec1) in treepositions[j:end] &&
        (pos2 + orthovec1) in treepositions[j:end]
    ) || (
        (pos1 - orthovec1) in treepositions[j:end] &&
        (pos2 - orthovec1) in treepositions[j:end]
    )
end

function part1()
    grid = open("input/day3.txt") do f
        collect.(readlines(f))
    end

    squarecount = 0
    for (i, row) in enumerate(grid)
        for j in eachindex(row)
            for k in 1:(length(row)-j)
                squarecount += issquare(grid, i, j, k) ? 1 : 0
            end
        end
    end
    return squarecount
end

function part2()
    grid = open("input/day3.txt") do f
        stack(collect.(readlines(f)); dims = 1)
    end

    treepositions = Vector{CartesianIndex{2}}()
    for index in CartesianIndices(grid)
        if grid[index] == '#'
            push!(treepositions, index)
        end
    end

    squarecount = 0
    for i in eachindex(treepositions)
        for j in (i+1):length(treepositions)
            squarecount += issquare(treepositions, i, j) ? 1 : 0
        end
    end
    return squarecount
end
