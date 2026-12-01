using Counters

function part1()
    ids = open("input/day1.txt") do f
        parse.(Int, readlines(f))
    end

    counter = Counter{Int}()
    incr!(counter, ids)
    return prod(collect_by_counts(counter)[1:3])
end

function part2()
    ids = open("input/day1.txt") do f
        parse.(Int, readlines(f))
    end

    counter = Counter{Int}()
    incr!(counter, ids)
    return prod(collect_by_counts(counter)[(end-2):end])
end
