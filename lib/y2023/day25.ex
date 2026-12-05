defmodule Y2023.Day25 do
  use Advent.Day, no: 25

  @min_cut_size 3

  def part1(graph, min_cut_size \\ @min_cut_size) do
    # So this is a graph, flow, minimum cut, etc. problem.
    # When I printed the graph out to a DOT diagram for my real input, I could
    # clearly see two bundles of nodes with just three lines connecting them -
    # those are the three edges that need to be removed.
    #
    # I tried the simpler Karger's algorithm, and it works, but because its
    # random it can take a loooooong time to arrive at the correct answer.
    # Let's try with the Stoer–Wagner algorithm instead.
    stoer_wagner(graph, min_cut_size, length(Map.keys(graph)))
  end

  defp stoer_wagner(graph, min_cut_size, node_count) do
    IO.puts(node_count - length(Map.keys(graph)))
    # |> dbg
    least_connected_node = least_connected_node(graph)
    connected_to = find_connected_to(least_connected_node, graph)

    {graph, new_node, cut_size} = contract_edge(graph, connected_to, least_connected_node)

    if cut_size == min_cut_size do
      length = length(String.split(new_node, "|"))
      (node_count - length) * length
    else
      stoer_wagner(graph, min_cut_size, node_count)
    end
  end

  defp least_connected_node(graph) do
    node = hd(Map.keys(graph))
    maximum_adjacency_search(graph, MapSet.new([node]))
  end

  # Find the least connected node to any nodes that we've already seen - that's where we can make a cut
  defp maximum_adjacency_search(graph, seen) do
    unseen = Map.keys(graph) |> Enum.reject(&MapSet.member?(seen, &1))

    if length(unseen) == 1 do
      # Found it!
      hd(unseen)
    else
      {node, _edges} =
        graph
        |> Map.take(unseen)
        |> Enum.max_by(fn {_node, edges} ->
          edges
          |> Enum.filter(fn {e, _} -> MapSet.member?(seen, e) end)
          |> Enum.sum_by(&elem(&1, 1))
        end)

      # IO.puts("adding #{node}")
      # dbg(MapSet.put(seen, node))

      maximum_adjacency_search(graph, MapSet.put(seen, node))
    end
  end

  defp find_connected_to(node, graph) do
    graph
    |> Map.get(node)
    |> Enum.max_by(fn {_to, size} -> size end)
    |> elem(0)
  end

  def contract_edge(graph, from, to) do
    # dbg({from, to})
    # dbg(graph)
    # Steps:
    # * This edge is removed
    # * A new vertex representing the combined vertices is added
    # * All edges to the old vertices are moved to the new vertex
    # * The old vertices are removed

    {to_move_from, graph} = Map.pop(graph, from, [])
    {to_move_to, graph} = Map.pop(graph, to, [])

    new_node =
      Enum.reduce(to_move_from, %{}, fn {f, weight}, acc ->
        if f == to do
          acc
        else
          Map.update(acc, f, weight, &(&1 + weight))
        end
      end)

    new_node =
      Enum.reduce(to_move_to, new_node, fn {t, weight}, acc ->
        if t == from do
          acc
        else
          Map.update(acc, t, weight, &(&1 + weight))
        end
      end)

    new_vertex = "#{from}|#{to}"

    graph =
      Enum.reduce(graph, %{}, fn {node, edges}, acc ->
        {f, edges} = Map.pop(edges, from, 0)
        {t, edges} = Map.pop(edges, to, 0)

        if f > 0 || t > 0 do
          Map.put(acc, node, Map.put(edges, new_vertex, f + t))
        else
          Map.put(acc, node, edges)
        end
      end)

    weight = Enum.sum_by(to_move_to, &elem(&1, 1))

    graph = Map.put(graph, new_vertex, new_node)

    # |> dbg
    {graph, to, weight}
  end

  def parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.reduce(%{}, fn line, graph ->
      [from, to] = String.split(line, ": ")
      to = String.split(to, " ")

      Enum.reduce(to, graph, fn to, graph ->
        graph
        |> Map.update(from, %{to => 1}, &Map.put(&1, to, 1))
        |> Map.update(to, %{from => 1}, &Map.put(&1, from, 1))
      end)
    end)
  end

  def part1_verify, do: input() |> parse_input() |> part1()

  def part1_sample do
    sample = """
    jqt: rhn xhk nvd
    rsh: frs pzl lsr
    xhk: hfx
    cmg: qnr nvd lhk bvb
    rhn: xhk bvb hfx
    bvb: xhk hfx
    pzl: lsr hfx nvd
    qnr: nvd
    ntq: jqt hfx bvb xhk
    nvd: lhk
    lsr: lhk
    rzs: qnr cmg lsr rsh
    frs: qnr lhk lsr
    """

    parse_input(sample) |> part1()
  end
end
