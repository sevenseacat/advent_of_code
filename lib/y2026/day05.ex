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

  def part2(inputs) do
    do_press([0], inputs, MapSet.new([0]))
    |> Enum.sum()
  end

  defp do_press([], _inputs, seen), do: seen

  defp do_press(list, inputs, seen) do
    # Try all combinations of next button press based on the current shown values
    # Discard any values we've already seen
    new_values =
      Enum.flat_map(list, fn val ->
        Enum.map(inputs, &press_button(&1, val))
      end)
      |> Enum.uniq()
      |> Enum.reject(&MapSet.member?(seen, &1))

    do_press(new_values, inputs, MapSet.union(seen, MapSet.new(new_values)))
  end

  def press_buttons(buttons) do
    Enum.reduce(buttons, 0, &press_button/2)
  end

  defp press_button(button, acc) do
    result =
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

    if result > 9999 do
      acc
    else
      result
    end
  end

  def part1_verify, do: part1(@input)
  def part2_verify, do: part2(@input)
end
