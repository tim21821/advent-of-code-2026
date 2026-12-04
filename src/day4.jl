function splitintochunks(barcode::AbstractString, len::Int)
    chunks = Vector{String}()
    i = 0
    while i * len <= length(barcode)
        push!(chunks, rpad(barcode[(i*len+1):min((i+1)*len, lastindex(barcode))], len, '?'))
        i += 1
    end
    return chunks
end

function getnuminstructions(barcode::AbstractString)
    n = 1
    while true
        chunks = splitintochunks(barcode, n)
        grid = stack(collect.(chunks); dims = 1)
        instructionmatch = true
        for col in eachcol(grid)
            instructionmatch =
                instructionmatch &&
                (length(unique(col)) == 1 || (length(unique(col)) == 2 && '?' in col))
        end
        if instructionmatch
            return n
        end
        n += 1
    end
end

function part1()
    lines = open("input/day4.txt") do f
        readlines(f)
    end

    return sum(getnuminstructions, lines)
end

function part2()
    lines = open("input/day4.txt") do f
        readlines(f)
    end

    barcode = join(lines)
    return getnuminstructions(barcode)
end
