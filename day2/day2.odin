#+feature dynamic-literals
package main

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"


//FILENAME :: "example.txt"
FILENAME :: "input.txt"

m := map[rune]int {
	'r' = 0,
	'o' = 1,
	'y' = 2,
	'g' = 3,
	'b' = 4,
	'v' = 5,
}

best_dist := "roygbv"

main :: proc() {
	data, err := os.read_entire_file(FILENAME, context.allocator)
	if err != nil {
		fmt.println("Error opening file", FILENAME)
	}
	defer delete(data, context.allocator)

	// fmt.println(string(data))


	it := strings.trim(string(data), "\n\r ")

	part1(it)
	part2(it)
}

part1 :: proc(it: string) {
	distance := 0
	curr := 'r'
	for c in it {
		if c not_in m {
			continue
		}

		if m[c] > m[curr] {
			distance += m[c] - m[curr]
			fmt.println(m[c] - m[curr])
		} else {
			travel := 5 - m[curr] + m[c] + 1
			distance += travel
			fmt.println(travel)
		}

		curr = rune(c)
	}

	fmt.println(distance)
}

part2 :: proc(it: string) {
	clone, err := strings.clone(it, context.allocator)
	res, _ := strings.split(clone, "", context.allocator)

	if err != nil {
		fmt.println("err")
		return
	}

	curr := 'r'
	for i := 0; i < len(res); i += 1 {
		swap_idx := i
		first := true
		outer: for j := m[curr]; j != m[curr] || first; j -= 1 {

			first = false
			if j < 0 {
				j = len(best_dist) - 1
			}
			searched := best_dist[j]

			for k := i; k < len(res); k += 1 {
				if res[k][0] == searched {
					swap_idx = k
					break outer
				}
			}
		}


		tmp := res[i]
		res[i] = res[swap_idx]
		res[swap_idx] = tmp
	}

	program := strings.join(res[:], "")
	fmt.println(clone)
	fmt.println(program)
	part1(program)
}
