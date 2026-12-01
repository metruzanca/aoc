package utils

func Reversed[T any](sorter func(a, b T) int) func(a, b T) int {
	return func(a, b T) int { return sorter(b, a) }
}
