package main

import "core:fmt"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"


//FILENAME :: "example.txt"
FILENAME :: "input.txt"

Entry :: struct {
	key:   int,
	value: int,
}

main :: proc() {
	data, err := os.read_entire_file(FILENAME, context.allocator)
	if err != nil {
		fmt.println("Error opening file", FILENAME)
	}
	defer delete(data, context.allocator)

	// fmt.println(string(data))

	m := make(map[int]int)
	defer delete(m)

	it := string(data)
	for line in strings.split_lines_iterator(&it) {
		num, ok := strconv.parse_int(line, 10)
		if ok == false {
			continue
		}

		if num not_in m {
			m[num] = 0
		}

		m[num] += 1
	}

	entries := make([dynamic]Entry, 0, len(m))
	defer delete(entries)

	for k, v in m {
		append(&entries, Entry{key = k, value = v})
	}

	slice.sort_by(entries[:], proc(a, b: Entry) -> bool {
		return a.value > b.value
	})

	top_3 := entries[:min(3, len(entries))]

	fmt.println(top_3[0].key * top_3[1].key * top_3[2].key)


	last_3 := entries[len(entries) - 3:]
	fmt.println(last_3[0].key * last_3[1].key * last_3[2].key)
}
