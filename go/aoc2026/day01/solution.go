package day01

import (
	"advent/utils"
	"cmp"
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

func byCount(a, b count) int {
	return cmp.Compare(b.count, a.count)
}

func solve(lines []string, by func(a count, b count) int) int {
	counts := map[int]int{}

	for _, line := range lines {
		value, _ := strconv.Atoi(line)
		counts[value]++
	}

	entries := make([]count, 0, len(counts))
	for k, v := range counts {
		entries = append(entries, count{key: k, count: v})
	}

	slices.SortFunc(entries, by)

	return entries[0].key * entries[1].key * entries[2].key
}

func Part1(lines []string) int {
	return solve(lines, byCount)
}

func Part2(lines []string) int {
	return solve(lines, utils.Reversed(byCount))
}
