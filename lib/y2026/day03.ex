defmodule Y2026.Day03 do
  use Advent.Day, no: 03
  alias Advent.Grid

  def part1({size, trees}) do
    for row <- 1..size//1,
        col <- 1..size//1,
        length <- 1..(size - row)//1,
        MapSet.member?(trees, {row, col}),
        MapSet.member?(trees, {row, col + length}),
        MapSet.member?(trees, {row + length, col}),
        MapSet.member?(trees, {row + length, col + length}) do
      {row, length}
    end
    |> length()
  end

  def part2({size, trees}) do
    for row <- 1..size//1,
        col <- 1..size//1,
        col_shift <- (-col + 1)..(size - col)//1,
        row_shift <- 1..(size - row)//1 do
      square =
        MapSet.new([
          {row, col},
          {row + row_shift, col + col_shift},
          {row - col_shift, col + row_shift},
          {row - col_shift + row_shift, col + row_shift + col_shift}
        ])

      if MapSet.subset?(square, trees), do: square
    end
    |> Enum.filter(& &1)
    |> Enum.uniq()
    |> length()
  end

  def parse_input(input) do
    grid = Grid.new(input)
    {size, size} = Grid.size(grid)

    {size,
     grid
     |> Enum.filter(fn {_coord, val} -> val == "#" end)
     |> Enum.map(&elem(&1, 0))
     |> MapSet.new()}
  end

  def part1_verify, do: input() |> parse_input() |> part1()
  def part2_verify, do: input() |> parse_input() |> part2()
end
