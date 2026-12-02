defmodule Y2024.Day21 do
  use Advent.Day, no: 21

  @inputs ["083A", "935A", "964A", "149A", "789A"]

  @numpad %{
    "7" => {1, 1},
    "8" => {1, 2},
    "9" => {1, 3},
    "4" => {2, 1},
    "5" => {2, 2},
    "6" => {2, 3},
    "1" => {3, 1},
    "2" => {3, 2},
    "3" => {3, 3},
    "0" => {4, 2},
    "A" => {4, 3}
  }

  @numpad2 """
  789
  456
  123
   0A
  """

  @dpad %{
    "^" => {1, 2},
    "A" => {1, 3},
    "<" => {2, 1},
    "v" => {2, 2},
    ">" => {2, 3}
  }

  @dpad2 """
   ^A
  <v>
  """

  @doc """
  207474 - too high
  205958 - too high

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

    length =
      type(value, "A", numpad())
      |> type("A", dpad(), dpad())
      |> type("A", dpad(), dpad())
      |> String.length()
      |> dbg()

    {length, num, length * num}
  end

  def why_dont_you_work do
    # My string
    type("379A", "A", numpad())
    |> type("A", dpad(), dpad())
    |> type("A", dpad(), dpad())
    |> full_replay()

    # Example string
    full_replay("<v<A>>^AvA^A<vA<AA>>^AAvA<^A>AAvA^A<vA>^AA<A>A<v<A>A>^AAAvA<^A>A")
  end

  def full_replay(string) do
    string
    |> replay("A", dpad2())
    |> replay("A", dpad2())
    |> replay("A", numpad2())
    |> dbg
  end

  def replay(string, current, pad \\ dpad2()) do
    graph = Advent.PathGrid.new(pad)

    run(
      String.graphemes(string),
      Enum.find(graph.units, &(&1.identifier == current)).position,
      graph,
      []
    )
  end

  defp run([], _, _, result), do: Enum.reverse(result) |> Enum.join()

  defp run([h | rest], {row1, col1}, graph, result) do
    dbg({h, {row1, col1}})
    Advent.PathGrid.display(graph.graph, graph.units, [{row1, col1}])

    {row2, col2} =
      case h do
        "^" -> {-1, 0}
        ">" -> {0, 1}
        "<" -> {0, -1}
        "v" -> {1, 0}
        "A" -> {0, 0}
      end

    result =
      if h == "A" do
        [Enum.find(graph.units, &(&1.position == {row1, col1})).identifier | result]
      else
        result
      end

    next_pos = {row1 + row2, col1 + col2}

    if !Advent.PathGrid.in_graph?(graph.graph, next_pos) do
      dbg(next_pos)
      raise "aaaaaaa"
    end

    run(rest, next_pos, graph, result)
  end

  @doc """
  iex> Day21.type("029A", "A", Day21.numpad())
  "<A^A^^>AvvvA"
  """
  def type(string, start, pad \\ numpad(), maybe_pad \\ nil) do
    do_moves(String.graphemes(string), Map.get(pad, start), pad, maybe_pad)
    |> List.flatten()
    |> Enum.join()
  end

  defp do_moves([], _current, _pad, _maybe_pad), do: []

  defp do_moves([next | rest], current, pad, maybe_pad) do
    next_pos = Map.fetch!(pad, next)
    [calculate_moves(current, next_pos, maybe_pad) | do_moves(rest, next_pos, pad, maybe_pad)]
  end

  # We can't always go one direction before the other, because the bots have to
  # avoid the gaps at all costs.
  defp calculate_moves({row1, col1} = from, {row2, col2} = to, pad) do
    col_move = to_move(col2 - col1, "<", ">")
    row_move = to_move(row2 - row1, "^", "v")

    cond do
      pad && col_move != [] && row_move != [] ->
        # We *could* go either way - which way do we goooooo?????
        # dbg("!!!!!!!")
        foo = Map.fetch!(pad, hd(col_move))
        foo2 = Map.fetch!(pad, hd(row_move))

        pathgrid = Advent.PathGrid.new(dpad2())
        col_path = Graph.get_shortest_path(pathgrid.graph, from, foo)
        row_path = Graph.get_shortest_path(pathgrid.graph, from, foo2)

        dbg({from, to})

        if length(col_path) < length(row_path) do
          [col_move, row_move, "A"]
        else
          [row_move, col_move, "A"]
        end

      col1 == 1 ->
        # Starting from col1, have to go left-right first across cols to avoid the gap
        [col_move, row_move, "A"]

      true ->
        # Always safe to go up-down first, then across
        [row_move, col_move, "A"]
    end
    |> List.flatten()
  end

  defp to_move(0, _neg, _pos), do: []
  defp to_move(val, _neg, pos) when val > 0, do: List.duplicate(pos, val)
  defp to_move(val, neg, _pos) when val < 0, do: List.duplicate(neg, abs(val))

  def numpad, do: @numpad
  def dpad, do: @dpad

  def numpad2, do: @numpad2
  def dpad2, do: @dpad2

  def part1_verify, do: part1(@inputs)
  # def part2_verify, do: input() |> parse_input() |> part2()
end
