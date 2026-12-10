defmodule Y2026.Day10Test do
  use ExUnit.Case, async: true
  alias Y2026.Day10
  doctest Day10

  @sample1 """
  ###################
  #@#...#@....#@....#
  #.#.#.#.###.#.#####
  #...#.#.#.#.#.#...#
  #.#####.#.#.#.#.#.#
  #....S#...#S#...#S#
  ###################
  """

  @sample2 """
  #########################
  #@..#.#@....#@..#.#@....#
  #.###.#.#####.#.#.#####.#
  #.....#.#...#.#.#.#.#...#
  #####.#.#.###.###.#.#.###
  #....S#....S#....S#....S#
  #########################
  """

  @sample3 """
  #########################
  #@..#...#@....#.#@......#
  #.#.#.#.#.#####.#.#.#####
  #.#...#.#.#.....#.#.....#
  #.#######.#.###.#.#####.#
  #...#...#.#...#.#.#...#.#
  #.#.#.###.###.#.#.###.#.#
  #.#....S#.....#S#...#..S#
  #########################
  """

  test "verification, part 1", do: assert(Day10.part1_verify() == 31_054_233_600)
  # test "verification, part 2", do: assert(Day10.part2_verify() == "update or delete me")

  describe "instruction_count/1" do
    test "sample 1" do
      assert Day10.parse_input(@sample1) |> Day10.instruction_count() == [28]
    end

    test "sample 2" do
      assert Day10.parse_input(@sample2) |> Day10.instruction_count() == [36]
    end

    test "sample 3" do
      assert Day10.parse_input(@sample3) |> Day10.instruction_count() == [48]
    end
  end
end
