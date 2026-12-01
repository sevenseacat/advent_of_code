defmodule Y2026.Day01Test do
  use ExUnit.Case, async: true
  alias Y2026.Day01
  doctest Day01

  @sample """
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  """

  test "verification, part 1", do: assert(Day01.part1_verify() == 50_516_100)
  test "verification, part 2", do: assert(Day01.part2_verify() == 65_444_400)

  test "part 1" do
    assert Day01.parse_input(@sample) |> Day01.part1() == 186_276
  end

  test "part 2" do
    assert Day01.parse_input(@sample) |> Day01.part2() == 193_050
  end
end
