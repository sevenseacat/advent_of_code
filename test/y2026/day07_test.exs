defmodule Y2026.Day07Test do
  use ExUnit.Case, async: true
  alias Y2026.Day07
  doctest Day07

  @sample """
  A is at 10606,13707
  B is +17,-161 from A
  C is -91,+60 from D
  E is at 10379,13888
  G is +0,-0 from H
  SHOVEL is between F and C
  F is at 9960,13817
  D is between E and B
  """

  test "verification, part 1", do: assert(Day07.part1_verify() == {14260, 19169})
  # test "verification, part 2", do: assert(Day07.part2_verify() == "update or delete me")

  test "part1/1" do
    assert Day07.parse_input(@sample) |> Day07.part1() == {10185, 13797}
  end

  test "parse_input/1" do
    result = %{
      "A" => [{:at, {10606, 13707}}],
      "B" => [{:near, "A", {17, -161}}],
      "C" => [{:near, "D", {-91, 60}}],
      "E" => [{:at, {10379, 13888}}],
      "G" => [{:near, "H", {0, 0}}],
      "SHOVEL" => [{:between, "F", "C"}],
      "F" => [{:at, {9960, 13817}}],
      "D" => [{:between, "E", "B"}]
    }

    assert Day07.parse_input(@sample) == result
  end
end
