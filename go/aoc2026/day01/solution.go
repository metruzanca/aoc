package day01

import (
	"cmp"
	"fmt"
	"slices"
	"strconv"
	"strings"
)

func Parse(input string) []string {
	return strings.Fields(input)
}

type count struct {
	key   int
	count int
}

func Part1(lines []string) int {
	counts := map[int]int{}

	for _, line := range lines {
		value, _ := strconv.Atoi(line)

		counts[value]++
	}

	entries := make([]count, 0, len(counts))
	for k, v := range counts {
		entries = append(entries, count{key: k, count: v})
	}

	slices.SortFunc(entries, func(a, b count) int {
		return cmp.Compare(b.count, a.count)
	})

	fmt.Println(entries[0].key)
	fmt.Println(entries[1].key)
	fmt.Println(entries[2].key)

	return entries[0].key * entries[1].key * entries[2].key
	// return 1
}

func Part2(lines []string) int {
	panic("part 2 not implemented")
}
