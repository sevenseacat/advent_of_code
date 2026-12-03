defmodule Y2024.Day21 do
  use Advent.Day, no: 21

  @inputs ["083A", "935A", "964A", "149A", "789A"]

  @numpad_movements %{
    {"0", "2"} => ["^A"],
    {"0", "8"} => ["^^^A"],
    {"0", "A"} => [">A"],
    {"1", "4"} => ["^A"],
    {"1", "7"} => ["^^A"],
    {"2", "9"} => ["^^>A", ">^^A"],
    {"3", "5"} => ["^<A", "<^A"],
    {"3", "7"} => ["^^<<A", "<<^^A"],
    {"3", "A"} => ["vA"],
    {"4", "5"} => [">A"],
    {"4", "9"} => ["^>>A", ">>^A"],
    {"4", "A"} => [">>vvA"],
    {"5", "6"} => [">A"],
    {"5", "A"} => ["vv>A", ">vvA"],
    {"6", "4"} => ["<<A"],
    {"6", "A"} => ["vvA"],
    {"7", "8"} => [">A"],
    {"7", "9"} => [">>A"],
    {"8", "0"} => ["vvvA"],
    {"8", "3"} => ["vv>A", ">vvA"],
    {"8", "9"} => [">A"],
    {"9", "3"} => ["vvA"],
    {"9", "6"} => ["vA"],
    {"9", "8"} => ["<A"],
    {"9", "A"} => ["vvvA"],
    {"A", "0"} => ["<A"],
    {"A", "1"} => ["^<<A"],
    {"A", "3"} => ["^A"],
    {"A", "4"} => ["^^<<A"],
    {"A", "7"} => ["^^^<<A"],
    {"A", "9"} => ["^^^A"]
  }

  @dpad_movements %{
    {"<", "<"} => ["A"],
    {"<", "v"} => [">A"],
    {"<", ">"} => [">>A"],
    {"<", "^"} => [">^A"],
    {"<", "A"} => [">>^A"],
    {"v", "v"} => ["A"],
    {"v", "<"} => ["<A"],
    {"v", ">"} => [">A"],
    {"v", "^"} => ["^A"],
    {"v", "A"} => ["^>A", ">^A"],
    {">", ">"} => ["A"],
    {">", "<"} => ["<<A"],
    {">", "v"} => ["<A"],
    {">", "^"} => ["<^A", "^<A"],
    {">", "A"} => ["^A"],
    {"^", "^"} => ["A"],
    {"^", "v"} => ["vA"],
    {"^", ">"} => ["v>A", ">vA"],
    {"^", "<"} => ["v<A"],
    {"^", "A"} => [">A"],
    {"A", "A"} => ["A"],
    {"A", "v"} => ["<vA", "v<A"],
    {"A", ">"} => ["vA"],
    {"A", "^"} => ["<A"],
    {"A", "<"} => ["v<<A"]
  }

  @doc """
  iex> Day21.part1(["029A", "980A", "179A", "456A", "379A"])
  126384
  """
  def part1(input) do
    input
    |> Enum.sum_by(fn str ->
      complexity(str) |> elem(2)
    end)
  end

  # def part2(input) do
  #   input
  #   |> Enum.sum_by(fn str ->
  #     complexity(str, 25) |> elem(2)
  #   end)
  # end

  @doc """
  iex> Day21.complexity("029A")
  {68, 29, 1972}

  iex> Day21.complexity("980A")
  {60, 980, 58800}

  iex> Day21.complexity("179A")
  {68, 179, 12172}

  iex> Day21.complexity("456A")
  {64, 456, 29184}

  iex> Day21.complexity("379A")
  {64, 379, 24256}
  """
  def complexity(value, turns \\ 2) do
    {num, "A"} = Integer.parse(value)

    numpad = type([value], "A", numpad_movements())

    result =
      for _i <- 1..turns, reduce: numpad do
        acc -> type(acc, "A", dpad_movements())
      end

    length =
      result
      |> hd()
      |> String.length()

    {length, num, length * num}
  end

  @doc """
  iex> Day21.type(["029A"], "A", Day21.numpad_movements())
  ["<A^A^^>AvvvA", "<A^A>^^AvvvA"]
  """
  def type(strings, start, pad) do
    Task.async_stream(strings, fn string ->
      (start <> string)
      |> String.graphemes()
      |> Enum.chunk_every(2, 1, :discard)
      |> Enum.map(fn [a, b] ->
        Map.fetch!(pad, {a, b})
      end)
      |> Advent.cartesian()
      |> Enum.map(&Enum.join/1)
    end)
    |> Enum.map(&elem(&1, 1))
    |> take_shortest()
    |> List.flatten()
  end

  defp take_shortest(list_of_lists) do
    list =
      list_of_lists
      |> Enum.map(fn i -> {i, String.length(hd(i))} end)
      |> Enum.sort_by(&elem(&1, 1))

    {_, shortest} = hd(list)

    Enum.take_while(list, fn {_, i} -> i == shortest end)
    |> Enum.map(&elem(&1, 0))
  end

  def numpad_movements, do: @numpad_movements
  def dpad_movements, do: @dpad_movements

  def part1_verify, do: part1(@inputs)
  # def part2_verify, do: part2(@inputs)
end
