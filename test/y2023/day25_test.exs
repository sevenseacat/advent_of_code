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

  test "verification, part 1", do: assert(Day25.part1_verify() == 600_225)

  test "part1" do
    assert Day25.parse_input(@sample) |> Day25.part1() == 54
  end

  test "the example from the algorithm paper" do
    data = %{
      "1" => %{"2" => 2, "5" => 3},
      "2" => %{"1" => 2, "5" => 2, "6" => 2, "3" => 3},
      "3" => %{"2" => 3, "7" => 2, "4" => 4},
      "4" => %{"3" => 4, "7" => 2, "8" => 2},
      "5" => %{"1" => 3, "2" => 2, "6" => 3},
      "6" => %{"5" => 3, "2" => 2, "7" => 1},
      "7" => %{"6" => 1, "3" => 2, "4" => 2, "8" => 3},
      "8" => %{"7" => 3, "4" => 2}
    }

    # The cut is between 2/3 and 6/7, splitting into two groups of 4
    # 1/2/5/6 and 3/4/7/8
    assert Day25.part1(data, 4) == 16
  end
end
