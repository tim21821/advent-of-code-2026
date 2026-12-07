using Memoization
using StaticArrays

const EXACT_RE = r"(?<location>[A-Z]+) is at (?<x>\d+),(?<y>\d+)"
const FROM_RE =
    r"(?<location1>[A-Z]+) is (?<x>[-+]\d+),(?<y>[-+]\d+) from (?<location2>[A-Z]+)"
const BETWEEN_RE =
    r"(?<location1>[A-Z]+) is between (?<location2>[A-Z]+) and (?<location3>[A-Z]+)"

@memoize function getposition(lines::Vector{<:AbstractString}, location::AbstractString)
    for line in lines
        m = match(EXACT_RE, line)
        if !isnothing(m) && m[:location] == location
            return SA[parse(Int, m[:x]), parse(Int, m[:y])]
        end
        m = match(FROM_RE, line)
        if !isnothing(m) && m[:location1] == location
            return getposition(lines, m[:location2]) +
                   SA[parse(Int, m[:x]), parse(Int, m[:y])]
        end
        m = match(BETWEEN_RE, line)
        if !isnothing(m) && m[:location1] == location
            return (getposition(lines, m[:location2]) + getposition(lines, m[:location3])) .÷
                   2
        end
    end
end

function part1()
    lines = readlines("input/day7.txt")

    position = getposition(lines, "SHOVEL")
    return "$(position[1]),$(position[2])"
end
