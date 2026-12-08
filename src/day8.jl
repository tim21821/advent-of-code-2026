function part1()
    lines = readlines("input/day8.txt")
    seed = split(lines[1], ": ")[2]
    start = parse(Int, split(lines[2], ": ")[2])
    len = parse(Int, split(lines[3], ": ")[2])

    generator = seed
    step = 1
    while length(generator) < start + len
        generator = generator * reverse(generator[step:2*step-1])
        step += 1
    end
    return generator[start:start+len-1]
end
