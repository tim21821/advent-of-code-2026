using Counters

function part1()
    ids = parse.(Int, readlines("input/day1.txt"))

    counts = counter(ids)
    return prod(collect_by_counts(counts)[1:3])
end

function part2()
    ids = parse.(Int, readlines("input/day1.txt"))

    counts = counter(ids)
    return prod(collect_by_counts(counts)[(end-2):end])
end
