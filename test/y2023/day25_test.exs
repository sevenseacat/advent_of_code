defmodule Y2023.Day25Test do
  use ExUnit.Case, async: true
  alias Y2023.Day25
  doctest Day25

  @sample """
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

  # Due to the random nature, sometimes its quick, sometimes its not
  @tag :skip
  test "verification, part 1", do: assert(Day25.part1_verify() == 600_225)

  test "part1" do
    assert Day25.parse_input(@sample) |> Day25.part1() == 54
  end
end
