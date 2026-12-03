package main

import "core:fmt"
import "core:math"
import "core:os"
import "core:slice"
import "core:strconv"
import "core:strings"


// FILENAME :: "example.txt"
FILENAME :: "input.txt"


main :: proc() {
	data, err := os.read_entire_file(FILENAME, context.allocator)
	if err != nil {
		fmt.println("Error opening file", FILENAME)
	}
	defer delete(data, context.allocator)

	grid := [dynamic][]string{}


	it := string(data)
	for line in strings.split_lines_iterator(&it) {
		parts, err := strings.split(line, "", context.allocator)
		if err != nil {
			continue
		}

		append(&grid, parts)
	}

	squares := 0
	for row_idx := 0; row_idx < len(grid); row_idx += 1 {
		for col_idx := 0; col_idx < len(grid[row_idx]); col_idx += 1 {
			symbol := grid[row_idx][col_idx]
			if symbol != "#" {
				continue
			}

			for i := col_idx + 1; i < len(grid[row_idx]); i += 1 {
				if is_hash(row_idx, i, grid) {
					dist := i - col_idx

					if is_hash(row_idx + dist, col_idx, grid) && is_hash(row_idx + dist, i, grid) {
						squares += 1
					}

				}
			}

		}
	}

	fmt.println(squares)

	squares = 0
	for row_idx := 0; row_idx < len(grid); row_idx += 1 {
		for col_idx := 0; col_idx < len(grid[row_idx]); col_idx += 1 {
			symbol := grid[row_idx][col_idx]
			if symbol != "#" {
				continue
			}

			for j := row_idx; j < len(grid); j += 1 {
				for i := col_idx + 1; i < len(grid[row_idx]); i += 1 {
					if is_hash(j, i, grid) {
						if check_square(col_idx, row_idx, i, j, grid) {
							squares += 1
						}
					}
				}
			}
		}
	}

	fmt.println(squares)
}

check_square :: proc(x1, y1, x2, y2: int, grid: [dynamic][]string) -> bool {
	// Edge Vector
	dx := x2 - x1
	dy := y2 - y1

	x3 := x2 - dy
	y3 := y2 + dx

	x4 := x1 - dy
	y4 := y1 + dx


	if is_hash(y1, x1, grid) &&
	   is_hash(y2, x2, grid) &&
	   is_hash(y3, x3, grid) &&
	   is_hash(y4, x4, grid) {
		return true
	}

	return false
}

is_hash :: proc(row: int, col: int, grid: [dynamic][]string) -> bool {
	if row < 0 || col < 0 {
		return false
	}

	if row >= len(grid) {
		return false
	}

	if col >= len(grid[row]) {
		return false
	}

	return grid[row][col] == "#"
}
