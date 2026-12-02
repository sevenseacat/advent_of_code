defmodule Y2026.Day02Test do
  use ExUnit.Case, async: true
  alias Y2026.Day02
  doctest Day02

  test "verification, part 1", do: assert(Day02.part1_verify() == 3337)
  test "verification, part 2", do: assert(Day02.part2_verify() == 5539)
end
