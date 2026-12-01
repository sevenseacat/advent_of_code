defmodule Y2026.Day01 do
  use Advent.Day, no: 01

  def part1(input), do: get_sorted(input, :desc)
  def part2(input), do: get_sorted(input, :asc)

  def get_sorted(input, direction, count \\ 3) do
    input
    |> Enum.frequencies()
    |> Enum.sort_by(&elem(&1, 1), direction)
    |> Enum.take(count)
    |> Enum.reduce(1, fn {id, _num}, acc -> acc * String.to_integer(id) end)
  end

  def parse_input(input) do
    String.split(input, "\n", trim: true)
  end

  def part1_verify, do: input() |> parse_input() |> part1()
  def part2_verify, do: input() |> parse_input() |> part2()
end
