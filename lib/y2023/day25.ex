defmodule Y2023.Day25 do
  use Advent.Day, no: 25

  @min_cut_size 3

  def part1(edges) do
    # So this is a graph, flow, minimum cut, etc. problem.
    # When I printed the graph out to a DOT diagram for my real input, I could
    # clearly see two bundles of nodes with just three lines connecting them -
    # those are the three edges that need to be removed.
    #
    # Let's try with Karger's algorithm.
    # It's random, but because we know what the min cut size is (how many edges
    # need to be cut), we can run it until we get the cut we want.
    edges
    |> Enum.map(&{&1, 1})
    |> karger(@min_cut_size)
    |> Enum.product_by(&length/1)
  end

  defp karger(edges, min_cut_size) do
    case multi_karger(edges) do
      {_, size} when size > min_cut_size ->
        karger(edges, min_cut_size)

      {[from, to], _size} ->
        [String.split(from, "|"), String.split(to, "|")]
    end
  end

  # Speed it up a bit by running it a bunch in parallel and taking the best answer each time
  defp multi_karger(edges) do
    Advent.pmap(1..System.schedulers_online(), fn _ -> do_karger(edges) end)
    |> Enum.min_by(fn {_, size} -> size end)
  end

  defp do_karger([edge]), do: edge

  defp do_karger(edges) do
    {[from, to], size} = Enum.random(edges)

    # Steps:
    # * This edge is removed
    # * A new vertex representing the combined vertices is added
    # * All edges to the old vertices are moved to the new vertex
    # * The old vertices are removed

    edges = Enum.reject(edges, &(&1 == {[from, to], size}))

    {to_move, edges} =
      Enum.split_with(edges, fn {[f, t], _s} -> from == t || from == f || to == t || to == f end)

    new_vertex = "#{from}|#{to}"

    to_move
    |> Enum.map(fn {[f, t], s} ->
      if f in [from, to],
        do: {Enum.sort([new_vertex, t]), s},
        else: {Enum.sort([f, new_vertex]), s}
    end)
    |> Enum.reduce(Map.new(), fn {edge, size}, acc ->
      Map.update(acc, edge, size, &(&1 + size))
    end)
    |> Enum.to_list()
    |> Enum.concat(edges)
    |> do_karger()
  end

  def parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.reduce([], fn line, list ->
      [from, to] = String.split(line, ": ")
      to = String.split(to, " ")

      Enum.reduce(to, list, fn to, list ->
        [[from, to] | list]
      end)
    end)
  end

  def part1_verify, do: input() |> parse_input() |> part1()
end
