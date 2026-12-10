defmodule Y2026.Day10 do
  use Advent.Day, no: 10

  alias Advent.PathGrid

  def part1(input) do
    Enum.product_by(input, &instruction_count/1)
  end

  # This is too slow for the real input - the second example with twelve small
  # grids has just too many possibilities of state, even though the grids themselves
  # are relatively small.
  # What's the trick here?
  def part2(input) do
    input
    |> Advent.pmap(&broadcast_count/1, timeout: :infinity, ordered: false)
    |> Enum.product()
  end

  def instruction_count(grids) when is_list(grids), do: Enum.map(grids, &instruction_count/1)

  def instruction_count(%PathGrid{graph: graph, units: units}) do
    {robots, shelters} = sort_out_units(units)

    Enum.map(robots, fn robot ->
      Enum.find_value(shelters, fn shelter ->
        Graph.get_shortest_path(graph, robot, shelter)
      end)
      # Don't include the start point, just the steps
      |> then(&(length(&1) - 1))
    end)
    |> Enum.sum()
  end

  def broadcast_count(grids) when is_list(grids), do: Enum.map(grids, &broadcast_count/1)

  def broadcast_count(%PathGrid{graph: graph, units: units}) do
    {robots, shelters} = sort_out_units(units)

    pairings =
      Enum.map(robots, fn robot ->
        shelter =
          Enum.find_value(shelters, fn shelter ->
            Graph.get_shortest_path(graph, robot, shelter)
          end)
          |> List.last()

        {robot, shelter}
      end)

    # Surely we need to do this with a BFS/PriorityQueue of all the possible moves, right?
    # Maybe with some serious pruning..........
    queue = add_to_queue([], [pairings])
    floor = PathGrid.floor_spaces(graph) |> MapSet.new()
    check_state(queue, [], floor, MapSet.new(), 0)
  end

  defp check_state([], [], _floor, _seen, _step), do: raise("No valid states!")

  defp check_state([], next, floor, seen, step) do
    check_state(next, [], floor, seen, step + 1)
  end

  defp check_state([pairings | rest], next, floor, seen, step) do
    # Advent.PathGrid.display(
    #   graph,
    #   Enum.map(pairings, &%{position: elem(&1, 1), identifier: "S"}),
    #   Enum.map(pairings, &elem(&1, 0))
    # )

    if MapSet.member?(seen, :erlang.phash2(pairings)) do
      check_state(rest, next, floor, seen, step)
    else
      if Enum.all?(pairings, fn {r, s} -> r == s end) do
        # Winner winner chicken dinner!
        step
      else
        next = add_to_queue(next, make_move(pairings, floor))
        check_state(rest, next, floor, MapSet.put(seen, :erlang.phash2(pairings)), step)
      end
    end
  end

  defp add_to_queue(queue, moves) do
    moves ++ queue
  end

  defp make_move(pairings, floor) do
    [{0, 1}, {0, -1}, {1, 0}, {-1, 0}]
    |> Enum.map(fn move ->
      Enum.map(pairings, fn {robot, shelter} -> {maybe_move(robot, move, floor), shelter} end)
    end)
    |> Enum.reject(fn move -> move == pairings end)

    # My first thought was that we shouldn't make moves that overall move the robots further away,
    # but sometimes they seemingly need to, to get into a good position that can then be a smooth
    # run to the shelter
  end

  defp maybe_move({row1, col1}, {row2, col2}, floor) do
    coord = {row1 + row2, col1 + col2}

    if MapSet.member?(floor, coord) do
      coord
    else
      {row1, col1}
    end
  end

  defp sort_out_units(units) do
    {robots, shelters} = Enum.split_with(units, &(&1.identifier == "@"))
    {Enum.map(robots, & &1.position), Enum.map(shelters, & &1.position)}
  end

  def parse_input(input) do
    input
    |> String.split("\n\n", trim: true)
    |> Enum.map(&PathGrid.new(&1))
  end

  def part1_verify, do: input() |> parse_input() |> part1()
  def part2_verify, do: input() |> parse_input() |> part2()
end
