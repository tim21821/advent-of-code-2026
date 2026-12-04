const WAYPOINTS = Dict('r' => 0, 'o' => 1, 'y' => 2, 'g' => 3, 'b' => 4, 'v' => 5)

function part1()
    input = readline("input/day2.txt")

    totaldistance = 0
    current = 'r'
    for point in input
        if WAYPOINTS[point] > WAYPOINTS[current]
            totaldistance += WAYPOINTS[point] - WAYPOINTS[current]
        else
            totaldistance += 6 + WAYPOINTS[point] - WAYPOINTS[current]
        end
        current = point
    end
    return totaldistance
end

function part2()
    input = readline("input/day2.txt")

    return 6 * length(input) - 5 # works if every color is present
end
