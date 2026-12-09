defmodule Y2026.Day09Test do
  use ExUnit.Case, async: true
  alias Y2026.Day09
  doctest Day09

  test "verification, part 1", do: assert(Day09.part1_verify() == 7_949_369_805)
  # test "verification, part 2", do: assert(Day09.part2_verify() == "update or delete me")

  describe "populate_unknown_traces/1" do
    test "sample 1" do
      input =
        Day09.parse_input("""
        ...#..
        ......
        F...F.
        L..7..
        ......
        ...#..
        """)

      expected =
        Day09.parse_input("""
        F-7#F7
        L.....
        F..JF.
        L..7..
        F.....
        L-J#LJ
        """)

      assert Day09.populate_unknown_traces(input) == expected
    end

    test "sample 2" do
      input =
        Day09.parse_input("""
        ..........
        .|.F..|...
        ..|....-..
        ...L.F-..J
        L...#...-.
        .....-...|
        ..7#L..|..
        |.........
        ..||..-.-.
        ..........
        """)

      expected =
        Day09.parse_input("""
        F7F-.....7
        |||F..|L..
        ..||FJL-..
        ...LJF-..J
        L..7#L..-7
        F..JF-.F7|
        |F7#L..|||
        |||F...JLJ
        ||||..---7
        LJLJL----J
        """)

      result = Day09.populate_unknown_traces(input)
      assert result == expected
    end
  end

  describe "time_to_print/1" do
    test "sample 1" do
      input =
        Day09.parse_input("""
        F-7
        |#|
        L-J
        """)

      assert Day09.time_to_print(input) == 50104
    end

    test "sample 2" do
      input =
        Day09.parse_input("""
        F7F-.....7
        |||F..|L..
        ..||FJL-..
        ...LJF-..J
        L..7#L..-7
        F..JF-.F7|
        |F7#L..|||
        |||F...JLJ
        ||||..---7
        LJLJL----J
        """)

      assert Day09.time_to_print(input) == 1_853_455
    end
  end
end
