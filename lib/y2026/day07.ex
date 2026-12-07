defmodule Y2026.Day07 do
  use Advent.Day, no: 07

  def part1(input) do
    known =
      Enum.reduce(input, Map.new(), fn
        {loc, {:at, coord}}, acc -> Map.put(acc, loc, coord)
        _, acc -> acc
      end)

    to_find = Map.keys(input) -- Map.keys(known)

    fill_in_blanks(known, input, to_find, "SHOVEL")
  end

  # @doc """
  # iex> Day07.part2("update or delete me")
  # "update or delete me"
  # """
  # def part2(input) do
  #   input
  # end

  defp fill_in_blanks(known, input, list, target) do
    {item, position} = Enum.find_value(list, &solve(&1, Map.fetch!(input, &1), known))

    if item == target do
      position
    else
      fill_in_blanks(Map.put(known, item, position), input, List.delete(list, item), target)
    end
  end

  defp solve(item, rule, known) do
    case rule do
      {:between, one, two} ->
        with {one_row, one_col} <- Map.get(known, one),
             {two_row, two_col} <- Map.get(known, two) do
          {item, {(one_row + two_row) / 2, (one_col + two_col) / 2}}
        else
          _ -> false
        end

      {:near, other, {offset_row, offset_col}} ->
        with {other_row, other_col} <- Map.get(known, other) do
          {item, {other_row + offset_row, other_col + offset_col}}
        else
          _ -> false
        end
    end
  end

  def parse_input(input) do
    to_coord = fn coord ->
      String.split(coord, ",") |> Enum.map(&String.to_integer/1) |> List.to_tuple()
    end

    input
    |> String.split("\n", trim: true)
    |> Enum.reduce(Map.new(), fn line, acc ->
      [location, "is" | rule_parts] = String.split(line, " ")

      rule =
        case rule_parts do
          ["at", coord] -> {:at, to_coord.(coord)}
          ["between", one, "and", two] -> {:between, one, two}
          [coord, "from", other] -> {:near, other, to_coord.(coord)}
        end

      Map.put(acc, location, rule)
    end)
  end

  def part1_verify, do: input() |> parse_input() |> part1()
  # def part2_verify, do: input() |> parse_input() |> part2()
end
