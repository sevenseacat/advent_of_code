defmodule Y2026.Day06Test do
  use ExUnit.Case, async: true
  alias Y2026.Day06
  doctest Day06

  @sample_in "7-8\n6-9,8\n1-4,6\n5-7,6,2\n9-2,4\n3-1\n8-3\n"

  @sample_out %{
    1 => MapSet.new([3, 4, 6]),
    2 => MapSet.new([9, 5]),
    3 => MapSet.new([1, 8]),
    4 => MapSet.new([9, 1]),
    5 => MapSet.new([7, 6, 2]),
    6 => MapSet.new([5, 1, 9, 8]),
    7 => MapSet.new([5, 8]),
    8 => MapSet.new([3, 7, 6]),
    9 => MapSet.new([2, 4, 6])
  }

  test "verification, part 1", do: assert(Day06.part1_verify() == 1480)
  # test "verification, part 2", do: assert(Day06.part2_verify() == "update or delete me")

  test "parse_input/1" do
    assert Day06.parse_input(@sample_in) == @sample_out
  end

  test "part1/1" do
    assert Day06.part1(@sample_out) == 6
  end

  test "to_grid/1" do
    # Rotated 90 degrees from the example because I've decided to take the
    # smallest corner as top-left
    assert Day06.to_grid(@sample_out) == %{
             {1, 1} => 2,
             {1, 2} => 5,
             {1, 3} => 7,
             {2, 1} => 9,
             {2, 2} => 6,
             {2, 3} => 8,
             {3, 1} => 4,
             {3, 2} => 1,
             {3, 3} => 3
           }
  end
end
