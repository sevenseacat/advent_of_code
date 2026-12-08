defmodule Y2026.Day08Test do
  use ExUnit.Case, async: true
  alias Y2026.Day08
  doctest Day08

  test "verification, part 1", do: assert(Day08.part1_verify() == "gsqcjhtqgsjhtnct")
  # test "verification, part 2", do: assert(Day08.part2_verify() == "update or delete me")
end
