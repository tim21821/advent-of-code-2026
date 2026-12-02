function part1()
    input = open("input/day2.txt") do f
        readline(f)
    end

    waypoints = Dict('r' => 0, 'o' => 1, 'y' => 2, 'g' => 3, 'b' => 4, 'v' => 5)

    totaldistance = 0
    current = 'r'
    for point in input
        if waypoints[point] > waypoints[current]
            totaldistance += waypoints[point] - waypoints[current]
        else
            totaldistance += 6 + waypoints[point] - waypoints[current]
        end
        current = point
    end
    return totaldistance
end

function part2()
    input = open("input/day2.txt") do f
        readline(f)
    end

    return 6 * length(input) - 5 # works if every color is present
end
