defmodule Y2026.Day03 do
  use Advent.Day, no: 03
  alias Advent.Grid

  def part1({size, trees}) do
    for {row, col} <- trees,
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
    for {row, col} <- trees, length <- 1..(size - row)//1, col_shift <- 1..length//1, reduce: 0 do
      acc ->
        row_shift = length - col_shift

        square =
          [
            {row, col},
            {row + row_shift, col + col_shift},
            {row + col_shift, col - row_shift},
            {row + col_shift + row_shift, col - row_shift + col_shift}
          ]

        if Enum.all?(square, &MapSet.member?(trees, &1)), do: acc + 1, else: acc
    end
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
