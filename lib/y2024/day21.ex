defmodule Y2024.Day21 do
  use Advent.Day, no: 21

  @inputs ["083A", "935A", "964A", "149A", "789A"]

  @numpad_directions %{
    ">" =>
      MapSet.new([
        {"1", "2"},
        {"2", "3"},
        {"4", "5"},
        {"5", "6"},
        {"7", "8"},
        {"8", "9"},
        {"0", "A"}
      ]),
    "<" =>
      MapSet.new([
        {"3", "2"},
        {"2", "1"},
        {"6", "5"},
        {"5", "4"},
        {"9", "8"},
        {"8", "7"},
        {"A", "0"}
      ]),
    "^" =>
      MapSet.new([
        {"1", "4"},
        {"4", "7"},
        {"0", "2"},
        {"2", "5"},
        {"5", "8"},
        {"A", "3"},
        {"3", "6"},
        {"6", "9"}
      ]),
    "v" =>
      MapSet.new([
        {"7", "4"},
        {"4", "1"},
        {"8", "5"},
        {"5", "2"},
        {"2", "0"},
        {"9", "6"},
        {"6", "3"},
        {"3", "A"}
      ])
  }

  @dpad_directions %{
    ">" => MapSet.new([{"<", "v"}, {"v", ">"}, {"^", "A"}]),
    "<" => MapSet.new([{"v", "<"}, {">", "v"}, {"A", "^"}]),
    "^" => MapSet.new([{"v", "^"}, {">", "A"}]),
    "v" => MapSet.new([{"^", "v"}, {"A", ">"}]),
    "" => MapSet.new([{"<", "<"}, {"v", "v"}, {">", ">"}, {"^", "^"}, {"A", "A"}])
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

  # @doc """
  # iex> Day21.part2("update or delete me")
  # "update or delete me"
  # """
  # def part2(input) do
  #   input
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
  def complexity(value) do
    {num, "A"} = Integer.parse(value)

    stuff =
      type([value], "A", numpad_directions())
      |> type("A", dpad_directions())
      |> type("A", dpad_directions())

    length =
      stuff
      |> hd()
      |> String.length()

    {length, num, length * num}
  end

  @doc """
  iex> Day21.type(["029A"], "A", Day21.numpad_directions())
  ["<A^A^^>AvvvA", "<A^A^>^AvvvA", "<A^A>^^AvvvA"]
  """
  def type(strings, start, pad) do
    g = Graph.new(vertex_identifier: & &1)

    g =
      Map.values(pad)
      |> Enum.map(&Enum.to_list/1)
      |> List.flatten()
      |> Enum.reduce(g, fn {from, to}, acc ->
        Graph.add_edge(acc, from, to)
      end)

    Task.async_stream(strings, fn string ->
      stuff =
        (start <> string)
        |> String.graphemes()
        |> Enum.chunk_every(2, 1, :discard)
        |> Enum.map(fn [a, b] ->
          take_shortest(Graph.get_paths(g, a, b))
        end)
        |> Advent.cartesian()

      stuff
      |> Enum.map(fn list ->
        list_to_moves(list, pad)
      end)
    end)
    |> Enum.map(&elem(&1, 1))
    |> List.flatten()
    |> take_shortest(&String.length/1)
  end

  def list_to_moves(list, pad) do
    list
    |> Enum.map(fn sublist ->
      sublist
      |> Enum.chunk_every(2, 1, :discard)
      |> Enum.map(fn [a, b] ->
        Enum.find_value(pad, fn {k, v} ->
          if MapSet.member?(v, {a, b}), do: k
        end)
      end)
      |> Enum.concat(["A"])
    end)
    |> List.flatten()
    |> Enum.join()
  end

  defp take_shortest(list, fun \\ &length/1) do
    list =
      list
      |> Enum.map(fn i -> {i, fun.(i)} end)
      |> Enum.sort_by(&elem(&1, 1))

    {_, shortest} = hd(list)

    Enum.take_while(list, fn {_, i} -> i == shortest end)
    |> Enum.map(&elem(&1, 0))
  end

  def numpad_directions, do: @numpad_directions
  def dpad_directions, do: @dpad_directions

  def part1_verify, do: part1(@inputs)
  # def part2_verify, do: input() |> parse_input() |> part2()
end
