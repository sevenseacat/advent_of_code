defmodule Y2023.Day25 do
  use Advent.Day, no: 25

  @min_cut_size 3

  def part1(edges) do
    # So this is a graph, flow, minimum cut, etc. problem.
    # When I printed the graph out to a DOT diagram for my real input, I could
    # clearly see two bundles of nodes with just three lines connecting them -
    # those are the three edges that need to be removed.
    #
    # I tried the simpler Karger's algorithm, and it works, but because its
    # random it can take a loooooong time to arrive at the correct answer.
    # Let's try with the Stoer–Wagner algorithm instead.
    edges
    |> Enum.map(&{&1, 1})
    |> stoer_wagner(@min_cut_size)
  end

  defp stoer_wagner(edges, min_cut_size) do
    nodes =
      Enum.reduce(edges, MapSet.new(), fn {[a, b], _num}, acc ->
        MapSet.put(acc, a) |> MapSet.put(b)
      end)

    node_count =
      nodes
      |> MapSet.size()

    node_size =
      run_stoer_wagner(edges, nodes, node_count, min_cut_size)
      |> String.split("|")
      |> length()

    (node_count - node_size) * node_size
  end

  defp run_stoer_wagner(edges, nodes, node_count, min_cut_size) do
    # dbg(edges)
    # dbg(nodes)
    # dbg(node_count)
    least_connected_node = least_connected_node(edges, nodes, node_count)
    connected_to = find_connected_to(least_connected_node, edges)
    {edges, new_node, weight} = contract_edge(edges, least_connected_node, connected_to)
    # dbg({new_node, weight})

    if weight == min_cut_size do
      new_node
    else
      nodes =
        nodes
        |> MapSet.delete(least_connected_node)
        |> MapSet.delete(connected_to)
        |> MapSet.put(new_node)

      run_stoer_wagner(edges, nodes, node_count - 1, min_cut_size)
    end
  end

  defp least_connected_node(edges, nodes, node_count) do
    IO.inspect(node_count)
    # Take the first node on the first edge as the base node
    node = hd(elem(hd(edges), 0))

    connected =
      Enum.reduce(1..(node_count - 2), MapSet.new([node]), fn _, seen ->
        # Find the most tightly-connected node to it
        map = Map.new()

        next =
          Enum.reduce(edges, map, fn {[a, b], size}, acc ->
            cond do
              MapSet.member?(seen, a) and !MapSet.member?(seen, b) ->
                Map.put(acc, b, size)

              MapSet.member?(seen, b) and !MapSet.member?(seen, a) ->
                Map.put(acc, a, size)

              true ->
                acc
            end
          end)
          |> Enum.max_by(&elem(&1, 1))
          |> elem(0)

        MapSet.put(seen, next)
      end)

    MapSet.difference(nodes, connected)
    |> Enum.to_list()
    |> hd()
  end

  defp find_connected_to(node, edges) do
    edges
    |> Enum.filter(fn {[a, b], _size} ->
      a == node || b == node
    end)
    |> Enum.max_by(fn {_edge, size} -> size end)
    |> then(fn {[a, b], _size} ->
      if a == node, do: b, else: a
    end)
  end

  defp contract_edge(edges, from, to) do
    # Steps:
    # * This edge is removed
    # * A new vertex representing the combined vertices is added
    # * All edges to the old vertices are moved to the new vertex
    # * The old vertices are removed

    edges =
      Enum.reject(edges, fn {edge, _size} -> edge == [from, to] || edge == [to, from] end)

    {to_move, edges} =
      Enum.split_with(edges, fn {[f, t], _s} -> from == t || from == f || to == t || to == f end)

    weight = Enum.sum_by(to_move, fn {_, size} -> size end)

    new_vertex = "#{from}|#{to}"

    edges =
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

    {edges, new_vertex, weight}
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
