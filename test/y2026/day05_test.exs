defmodule Y2026.Day05Test do
  use ExUnit.Case, async: true
  alias Y2026.Day05
  doctest Day05

  @sample [{:num, 9}, {:mult, 9}, {:div, 2}, {:replace, 1, 9}, :octal, :backspace]

  test "verification, part 1", do: assert(Day05.part1_verify() == 17661)
  test "verification, part 2", do: assert(Day05.part2_verify() == 42_533_537)

  test "part1" do
    assert Day05.part1(@sample) == 4268
  end

  test "part2" do
    assert Day05.part2(@sample) == 35_332_647
  end

  test "press_buttons/1" do
    %{
      1 => [{:num, 9}, :octal, :backspace],
      2 => [{:num, 9}, {:div, 2}, {:div, 2}],
      4 => [{:num, 9}, {:div, 2}],
      5 => [{:num, 9}, :octal, {:div, 2}],
      8 => [{:num, 9}, {:mult, 9}, :backspace],
      9 => [{:num, 9}],
      11 => [{:num, 9}, :octal],
      13 => [{:num, 9}, :octal, :octal],
      36 => [{:num, 9}, {:div, 2}, {:mult, 9}],
      40 => [{:num, 9}, {:mult, 9}, {:div, 2}],
      49 => [{:num, 9}, {:num, 9}, {:div, 2}],
      81 => [{:num, 9}, {:mult, 9}],
      89 => [{:num, 9}, {:mult, 9}, {:replace, 1, 9}],
      99 => [{:num, 9}, {:num, 9}],
      119 => [{:num, 9}, :octal, {:num, 9}],
      121 => [{:num, 9}, {:mult, 9}, :octal],
      143 => [{:num, 9}, {:num, 9}, :octal],
      729 => [{:num, 9}, {:mult, 9}, {:mult, 9}],
      819 => [{:num, 9}, {:mult, 9}, {:num, 9}],
      891 => [{:num, 9}, {:num, 9}, {:mult, 9}],
      999 => [{:num, 9}, {:num, 9}, {:num, 9}]
    }
    |> Enum.each(fn {answer, buttons} ->
      assert Day05.press_buttons(buttons) == answer
    end)
  end
end
