defmodule Y2026.Day06 do
  use Advent.Day, no: 06

  alias Advent.Grid

  def part1(input) do
    grid = to_grid(input)
    {max, max} = Grid.size(grid)
    Map.fetch!(grid, {round(max / 2), round(max / 2)})
  end

  # @doc """
  # iex> Day06.part2("update or delete me")
  # "update or delete me"
  # """
  # def part2(input) do
  #   input
  # end

  def to_grid(input) do
    size = :math.sqrt(length(Map.keys(input))) |> trunc()

    # Find the four corners, start from the lowest numerically - that will be top-left
    {top_left, nodes} =
      input
      |> Enum.filter(fn {_num, nodes} -> MapSet.size(nodes) == 2 end)
      |> Enum.min_by(&elem(&1, 0))

    [right, down] = Enum.sort(nodes)

    start = %{
      {1, 1} => top_left,
      {1, 2} => right,
      {2, 1} => down
    }

    seen = MapSet.new([top_left, right, down])

    # The rest of the grid will have to be filled out by diagonals
    # eg. {2,2} can be added because its the common sibling of {1,2} and {2,1} that isn't {1,1},
    # then {1,3}, and the diagonal leading up-right from {2,2} (just {3,1})
    # Rinse and repeat
    #
    # eg. If we had a 5x5 -
    # {2,2}, {1,3}, {3,1},
    # {3,2}, {4,1}, {2,3}, {1,4},
    # {4,2}, {5,1}, {3,3}, {4,2}, {1,5},
    # {5,2}, ...
    Enum.reduce(2..(size + 1), {start, seen}, fn row, state ->
      # IO.inspect({row, 2}, label: "1")
      # IO.inspect({row + 1, 1}, label: "2")

      state =
        write_grid_value(state, {row, 2}, input, size)
        |> write_grid_value({row + 1, 1}, input, size)

      Enum.reduce(3..size, state, fn col, state ->
        # This took way more debugging than I'd like to admit
        # IO.inspect({row - col + 2, col}, label: "3")
        write_grid_value(state, {row - col + 2, col}, input, size)
      end)
    end)
    |> elem(0)
  end

  defp write_grid_value(state, {row, col}, _input, size)
       when row > size or col > size or row < 1 or col < 1, do: state

  defp write_grid_value({grid, seen}, {row, col}, input, _size) do
    value =
      cond do
        row == 1 ->
          Map.fetch!(input, Map.fetch!(grid, {row, col - 1}))

        col == 1 ->
          Map.fetch!(input, Map.fetch!(grid, {row - 1, col}))

        true ->
          MapSet.intersection(
            Map.fetch!(input, Map.fetch!(grid, {row - 1, col})),
            Map.fetch!(input, Map.fetch!(grid, {row, col - 1}))
          )
      end
      |> Enum.to_list()
      |> Enum.find(&(!MapSet.member?(seen, &1)))

    {Map.put(grid, {row, col}, value), MapSet.put(seen, value)}
  end

  def parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.reduce(%{}, fn string, acc ->
      [from | to] =
        String.split(string, ["-", ","])
        |> Enum.map(&String.to_integer/1)

      Enum.reduce(to, acc, fn to, acc ->
        acc
        |> Map.update(from, MapSet.new([to]), &MapSet.put(&1, to))
        |> Map.update(to, MapSet.new([from]), &MapSet.put(&1, from))
      end)
    end)
  end

  def part1_verify, do: input() |> parse_input() |> part1()
  # def part2_verify, do: input() |> parse_input() |> part2()
end
