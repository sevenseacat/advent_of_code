defmodule Y2026.Day05 do
  use Advent.Day, no: 05

  @input [
    {:num, 1},
    {:mult, 6},
    {:num, 8},
    {:replace, 0, 5},
    {:div, 3},
    :octal,
    :backspace,
    {:replace, 1, 9},
    {:mult, 7}
  ]

  def part1(inputs) do
    Enum.reduce(0..3, MapSet.new(), fn press_count, acc ->
      inputs
      |> Advent.permutations_with_repetitions(press_count)
      |> Enum.reduce(acc, fn buttons, acc ->
        MapSet.put(acc, press_buttons(buttons))
      end)
    end)
    |> Enum.sum()
  end

  # @doc """
  # iex> Day05.part2("update or delete me")
  # "update or delete me"
  # """
  # def part2(input) do
  #   input
  # end

  def press_buttons(buttons) do
    Enum.reduce(buttons, 0, fn button, acc ->
      case button do
        {:num, val} ->
          if acc == 0, do: val, else: "#{acc}#{val}" |> String.to_integer()

        {:mult, val} ->
          acc * val

        {:replace, from, to} ->
          Integer.digits(acc)
          |> Enum.map(fn digit ->
            if digit == from, do: to, else: digit
          end)
          |> Integer.undigits()

        {:div, num} ->
          div(acc, num)

        :octal ->
          Integer.to_string(acc, 8)
          |> String.to_integer()

        :backspace ->
          div(acc, 10)
      end
    end)
  end

  def part1_verify, do: part1(@input)
  # def part2_verify, do: input() |> part2()
end
