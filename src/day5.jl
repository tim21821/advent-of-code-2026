function generatenumbers(numbers::Set{Int}, buttons::Vector{<:AbstractString})
    possiblenumbers = Set{Int}()
    for number in numbers
        for button in buttons
            if all(isdigit, button)
                push!(possiblenumbers, 10*number + parse(Int, button))
            elseif startswith(button, '*')
                push!(possiblenumbers, number * parse(Int, button[2:end]))
            elseif startswith(button, '/')
                push!(possiblenumbers, number ÷ parse(Int, button[2:end]))
            elseif occursin("->", button)
                from, to = split(button, "->")
                replaced = replace(string(number), from=>to)
                push!(possiblenumbers, parse(Int, replaced))
            elseif button == "oct"
                push!(possiblenumbers, parse(Int, string(number, base = 8)))
            elseif button == "bksp"
                push!(possiblenumbers, number ÷ 10)
            end
        end
    end
    return possiblenumbers
end

function part1()
    input = readline("input/day5.txt")

    buttons = [button[2:(end-1)] for button in split(input)]
    possiblenumbers = Set([0])
    for _ in 1:3
        union!(possiblenumbers, generatenumbers(possiblenumbers, buttons))
    end

    return sum(possiblenumbers)
end

function part2()
    input = readline("input/day5.txt")

    buttons = [button[2:(end-1)] for button in split(input)]
    possiblenumbers = Set{Int}()
    newnumbers = Set([0])
    while !issubset(newnumbers, possiblenumbers)
        possiblenumbers = newnumbers
        newnumbers = union(possiblenumbers, generatenumbers(possiblenumbers, buttons))
        filter!(num -> num < 10000, newnumbers)
    end

    return sum(possiblenumbers)
end
