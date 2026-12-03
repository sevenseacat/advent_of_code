defmodule Y2026.Day03Test do
  use ExUnit.Case, async: true
  alias Y2026.Day03
  doctest Day03

  test "verification, part 1", do: assert(Day03.part1_verify() == 402)
  test "verification, part 2", do: assert(Day03.part2_verify() == 1929)

  test "part1" do
    [
      {1,
       [
         "#...#\n.....\n.....\n.....\n#...#",
         ".#..#\n.....\n.....\n.#..#\n.....",
         ".....\n.....\n.##..\n.##..\n.....",
         "#.###\n.##.#\n##.##\n.#.#.\n.##.#"
       ]},
      {2,
       [
         "#..#\n.##.\n.##.\n#..#",
         "#...#\n.....\n..#.#\n.....\n#.#.#",
         "#...#..\n.......\n..#...#\n.......\n#...#..\n.......\n..#...#",
         ".##..\n.##.#\n.....\n#.##.\n..##."
       ]},
      {5, ["#.#.#\n.....\n#.#.#\n.....\n#.#.#"]},
      {30, ["#####\n#####\n#####\n#####\n#####"]}
    ]
    |> Enum.each(fn {num, grids} ->
      Enum.each(grids, fn grid ->
        assert Day03.parse_input(grid) |> Day03.part1() == num
      end)
    end)
  end

  test "part2" do
    [
      {1,
       [
         "#...#\n.....\n.....\n.....\n#...#",
         ".#...\n....#\n.....\n#....\n...#.",
         "..#..\n.....\n#...#\n.....\n..#..",
         "....#..\n.......\n#......\n.......\n......#\n.......\n..#...."
       ]},
      {6,
       [
         "#..#..#\n.......\n.......\n#..#..#\n.......\n.......\n#..#..#",
         "..#....\n....#..\n.#....#\n...#...\n#....#.\n..#....\n....#.."
       ]},
      {5, ["#.###\n.##.#\n##.##\n.#.#.\n.##.#"]},
      {196, ["#######\n#######\n#######\n#######\n#######\n#######\n#######"]}
    ]
    |> Enum.each(fn {num, grids} ->
      Enum.each(grids, fn grid ->
        assert Day03.parse_input(grid) |> Day03.part2() == num
      end)
    end)
  end
end
