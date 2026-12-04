splitintochunks(barcode::AbstractString, len::Int) = [
    rpad(barcode[i:min(i+len-1, lastindex(barcode))], len, '?') for
    i in 1:len:length(barcode)
]

function columnmatches(col)
    numchars = length(unique(col))
    numchars == 1 || (numchars == 2 && '?' in col)
end

function getnuminstructions(barcode::AbstractString)
    for n in 1:length(barcode)
        chunks = splitintochunks(barcode, n)
        grid = stack(collect.(chunks); dims = 1)
        if all(col -> columnmatches(col), eachcol(grid))
            return n
        end
    end
end

function part1()
    lines = readlines("input/day4.txt")

    return sum(getnuminstructions, lines)
end

function part2()
    lines = readlines("input/day4.txt")

    barcode = join(lines)
    return getnuminstructions(barcode)
end
