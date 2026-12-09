defmodule Y2026.Day09 do
  use Advent.Day, no: 09

  alias Advent.Grid

  def part1(grid) do
    grid
    |> populate_unknown_traces()
    |> time_to_print()
  end

  # @doc """
  # iex> Day09.part2("update or delete me")
  # "update or delete me"
  # """
  # def part2(input) do
  #   input
  # end

  def populate_unknown_traces(grid) do
    updated_grid =
      Enum.map(grid, fn {coord, value} ->
        new_val =
          cond do
            value != "." ->
              value

            blocked?(grid, coord, :up) && blocked?(grid, coord, :left) ->
              "F"

            blocked?(grid, coord, :down) && blocked?(grid, coord, :left) ->
              "L"

            blocked?(grid, coord, :up) && blocked?(grid, coord, :right) ->
              "7"

            blocked?(grid, coord, :down) && blocked?(grid, coord, :right) ->
              "J"

            blocked?(grid, coord, :up) && blocked?(grid, coord, :down) ->
              "-"

            connected?(grid, coord, :up) && connected?(grid, coord, :left) ->
              "J"

            connected?(grid, coord, :down) && connected?(grid, coord, :left) ->
              "7"

            connected?(grid, coord, :right) && connected?(grid, coord, :down) ->
              "F"

            connected?(grid, coord, :right) && connected?(grid, coord, :up) ->
              "L"

            connected?(grid, coord, :up) && connected?(grid, coord, :down) ->
              "|"

            connected?(grid, coord, :left) && connected?(grid, coord, :right) ->
              "-"

            blocked?(grid, coord, :left) && blocked?(grid, coord, :right) ->
              "|"

            true ->
              value
          end

        {coord, new_val}
      end)
      |> Map.new()

    if updated_grid == grid do
      grid
    else
      populate_unknown_traces(updated_grid)
    end
  end

  defp connected?(val, :right), do: val in ["-", "7", "J"]
  defp connected?(val, :left), do: val in ["-", "F", "L"]
  defp connected?(val, :down), do: val in ["|", "J", "L"]
  defp connected?(val, :up), do: val in ["|", "F", "7"]
  defp connected?(grid, coord, dir), do: connected?(Map.get(grid, dir(coord, dir)), dir)

  defp blocked?(".", _dir), do: false
  defp blocked?(val, dir), do: val in [nil, "#"] || !connected?(val, dir)
  defp blocked?(grid, coord, dir), do: blocked?(Map.get(grid, dir(coord, dir)), dir)

  defp dir({row, col}, :up), do: {row - 1, col}
  defp dir({row, col}, :down), do: {row + 1, col}
  defp dir({row, col}, :left), do: {row, col - 1}
  defp dir({row, col}, :right), do: {row, col + 1}

  def time_to_print(grid) do
    Enum.sum_by(grid, fn {{row, col}, val} ->
      time_to_print_char(val) * (row + (col - 1) * 1000)
    end)
  end

  defp time_to_print_char(val) do
    Map.fetch!(
      %{"#" => 0, "." => 0, "|" => 2, "-" => 3, "F" => 5, "7" => 7, "L" => 11, "J" => 13},
      val
    )
  end

  def parse_input(input) do
    Grid.new(input)
  end

  def part1_verify, do: input() |> parse_input() |> part1()
  # def part2_verify, do: input() |> parse_input() |> part2()
end
