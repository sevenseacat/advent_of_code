defmodule Y2023.Day24Test do
  use ExUnit.Case, async: true
  alias Y2023.Day24
  doctest Day24

  @one hd(Day24.parse_input("19, 13, 30 @ -2,  1, -2"))
  @two hd(Day24.parse_input("18, 19, 22 @ -1, -1, -2"))
  @three hd(Day24.parse_input("20, 25, 34 @ -2, -2, -4"))
  @four hd(Day24.parse_input("12, 31, 28 @ -1, -2, -1"))
  @five hd(Day24.parse_input("20, 19, 15 @  1, -5, -3"))

  test "verification, part 1", do: assert(Day24.part1_verify() == 12740)
  # test "verification, part 2", do: assert(Day24.part2_verify() == "update or delete me")

  test "part1/1" do
    assert Day24.part1([@one, @two, @three, @four, @five], {7, 27}) == 2
  end

  describe "part1 helpers" do
    test "one and two" do
      assert Day24.paths_cross?(@one, @two) == {14 + 1 / 3, 15 + 1 / 3}
      assert Day24.valid_position_cross?(@one, @two, {7, 27})
      assert Day24.valid_time_cross?(@one, @two)
    end

    test "one and three" do
      assert Day24.paths_cross?(@one, @three) == {11 + 2 / 3, 16 + 2 / 3}
      assert Day24.valid_position_cross?(@one, @three, {7, 27})
      assert Day24.valid_time_cross?(@one, @three)
    end

    test "one and four" do
      assert Day24.paths_cross?(@one, @four) == {6.2, 19.4}
      refute Day24.valid_position_cross?(@one, @four, {7, 27})
      assert Day24.valid_time_cross?(@one, @four)
    end

    test "one and five" do
      assert Day24.paths_cross?(@one, @five)
      refute Day24.valid_time_cross?(@one, @five)
    end

    test "two and three" do
      refute Day24.paths_cross?(@two, @three)
    end

    test "two and four" do
      assert Day24.paths_cross?(@two, @four) == {-6.0, -5.0}
      refute Day24.valid_position_cross?(@two, @four, {7, 27})
      assert Day24.valid_time_cross?(@two, @four)
    end

    test "two and five" do
      assert Day24.paths_cross?(@two, @five)
      refute Day24.valid_time_cross?(@two, @five)
    end

    test "three and four" do
      assert Day24.paths_cross?(@three, @four) == {-2.0, 3.0}
      refute Day24.valid_position_cross?(@three, @four, {7, 27})
    end

    test "three and five" do
      assert Day24.paths_cross?(@three, @five)
      refute Day24.valid_time_cross?(@three, @five)
    end

    test "four and five" do
      assert Day24.paths_cross?(@four, @five)
      refute Day24.valid_time_cross?(@four, @five)
    end
  end
end
