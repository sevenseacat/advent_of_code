defmodule Y2026.Day03 do
  use Advent.Day, no: 03
  alias Advent.Grid

  def part1(grid) do
    {size, size} = Grid.size(grid)

    trees =
      grid
      |> Enum.filter(fn {_coord, val} -> val == "#" end)
      |> Enum.map(&elem(&1, 0))
      |> MapSet.new()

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

  # @doc """
  # iex> Day03.part2("update or delete me")
  # "update or delete me"
  # """
  # def part2(input) do
  #   input
  # end

  def parse_input(input) do
    Grid.new(input)
  end

  def part1_verify, do: input() |> parse_input() |> part1()
  # def part2_verify, do: input() |> parse_input() |> part2()
end
