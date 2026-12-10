defmodule Y2026.Day10 do
  use Advent.Day, no: 10

  alias Advent.PathGrid

  def part1(input) do
    Enum.product_by(input, &instruction_count/1)
  end

  # @doc """
  # iex> Day10.part2("update or delete me")
  # "update or delete me"
  # """
  # def part2(input) do
  #   input
  # end

  def instruction_count(grids) when is_list(grids), do: Enum.map(grids, &instruction_count/1)

  def instruction_count(%PathGrid{graph: graph, units: units}) do
    {robots, shelters} =
      Enum.split_with(units, &(&1.identifier == "@"))

    Enum.map(robots, fn %PathGrid.Unit{position: robot} ->
      Enum.find_value(shelters, fn %PathGrid.Unit{position: shelter} ->
        Graph.get_shortest_path(graph, robot, shelter)
      end)
      # Don't include the start point, just the steps
      |> then(&(length(&1) - 1))
    end)
    |> Enum.sum()
  end

  def parse_input(input) do
    input
    |> String.split("\n\n", trim: true)
    |> Enum.map(&PathGrid.new(&1))
  end

  def part1_verify, do: input() |> parse_input() |> part1()
  # def part2_verify, do: input() |> parse_input() |> part2()
end
