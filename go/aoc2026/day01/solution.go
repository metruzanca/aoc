package day01

import (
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

type order int

const (
	desc order = -1
	asc  order = 1
)

func (o order) cmp(a, b count) int {
	return int(o) * cmp.Compare(a.count, b.count)
}

func box_sorter(lines []string, order order) []count {
	counts := map[int]int{}

	for _, line := range lines {
		value, _ := strconv.Atoi(line)
		counts[value]++
	}

	entries := make([]count, 0, len(counts))
	for k, v := range counts {
		entries = append(entries, count{key: k, count: v})
	}

	slices.SortFunc(entries, order.cmp)

	return entries
}

func Part1(lines []string) int {
	entries := box_sorter(lines, desc)
	return entries[0].key * entries[1].key * entries[2].key
}

func Part2(lines []string) int {
	entries := box_sorter(lines, asc)
	return entries[0].key * entries[1].key * entries[2].key
}
