using DataStructures

function issquare(grid::Vector{Vector{Char}}, row::Int, col::Int, step::Int)
    if !checkbounds(Bool, grid, row+step) || !checkbounds(Bool, grid[row], col+step)
        return false
    end
    return grid[row][col] == '#' &&
           grid[row+step][col] == '#' &&
           grid[row][col+step] == '#' &&
           grid[row+step][col+step] == '#'
end

function issquare(
    treepositions::Vector{CartesianIndex{2}},
    treeindices::DefaultDict{CartesianIndex{2},Int},
    i::Int,
    j::Int,
)
    pos1 = treepositions[i]
    pos2 = treepositions[j]
    vec = pos2 - pos1
    orthovec = CartesianIndex(-vec[2], vec[1])
    k = treeindices[pos1+orthovec]
    l = treeindices[pos2+orthovec]
    if k > j && l > j
        return true
    end
    k = treeindices[pos1-orthovec]
    l = treeindices[pos2-orthovec]
    return k > j && l > j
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

    treepositions = findall(c -> c == '#', grid)
    indices =
        DefaultDict(0, Dict(pos => index for (index, pos) in enumerate(treepositions)))

    squarecount = 0
    for i in eachindex(treepositions)
        for j in (i+1):length(treepositions)
            squarecount += issquare(treepositions, indices, i, j) ? 1 : 0
        end
    end
    return squarecount
end
