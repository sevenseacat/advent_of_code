defmodule Y2026.Day04Test do
  use ExUnit.Case, async: true
  alias Y2026.Day04
  doctest Day04

  test "verification, part 1", do: assert(Day04.part1_verify() == 8027)
  # test "verification, part 2", do: assert(Day04.part2_verify() == "update or delete me")
end
