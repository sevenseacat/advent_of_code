defmodule Y2024.Day25Test do
  use ExUnit.Case, async: true
  alias Y2024.Day25
  doctest Day25

  test "verification, part 1", do: assert(Day25.part1_verify() == 3671)

  test "parse_input" do
    input = """
    #####
    .####
    .####
    .####
    .#.#.
    .#...
    .....

    .....
    #....
    #....
    #...#
    #.#.#
    #.###
    #####
    """

    assert Day25.parse_input(input) == %{lock: [[0, 5, 3, 4, 3]], key: [[5, 0, 2, 1, 3]]}
  end
end
