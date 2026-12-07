using DataStructures

function constructgraph(lines::Vector{<:AbstractString})
    graph = DefaultDict{Int, Vector{Int}}(() -> Vector{Int}())
    for line in lines
        from, tolist = split(line, '-')
        for to in split(tolist, ',')
            push!(graph[parse(Int, from)], parse(Int, to))
            push!(graph[parse(Int, to)], parse(Int, from))
        end
    end
    return graph
end

function findcorners(graph::AbstractDict{Int, Vector{Int}})
    corners = Vector{Int}()
    for (light, connections) in graph
        if length(connections) == 2
            push!(corners, light)
        end
    end
    return corners
end

function getdistances(graph, from)
    distances = Dict{Int, Int}(from => 0)
    queue = Queue{Int}()
    enqueue!(queue, from)

    while !isempty(queue)
        light = dequeue!(queue)
        distance = distances[light]

        for nextlight in graph[light]
            if !haskey(distances, nextlight)
                distances[nextlight] = distance + 1
                enqueue!(queue, nextlight)
            end
        end
    end

    return distances
end

function part1()
    lines = readlines("input/day6.txt")

    graph = constructgraph(lines)
    gridsize = trunc(Int, sqrt(length(graph)))
    corners = findcorners(graph)
    for light in keys(graph)
        distances = getdistances(graph, light)

        if all(corner -> distances[corner] == gridsize - 1, corners)
            return light
        end
    end
end
