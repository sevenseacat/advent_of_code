defmodule Y2026.Day02 do
  use Advent.Day, no: 02

  @doc """
  iex> Day02.part1("roygbv")
  11

  iex> Day02.part1("vbgyor")
  30

  iex> Day02.part1("vvvvvv")
  35
  """
  def part1(input) do
    path = path_positions()

    Enum.reduce(String.graphemes(input), {0, 0}, fn step, {count, current} ->
      next = Map.fetch!(path, step)
      {count + num_steps(current, next), next}
    end)
    |> elem(0)
  end

  @doc """
  iex> Day02.part2("vrvbvg")
  33

  iex> Day02.part2("groovyyoyo")
  55

  iex> Day02.part2("roygbvroygbvroygbv")
  103
  """
  def part2(input) do
    frequencies = Enum.frequencies(String.graphemes(input))
    path = path_positions()
    flipped_path = Map.new(path, fn {k, v} -> {v, k} end)
    take_step(frequencies, "r", {path, flipped_path, 6, 0})
  end

  # End of the line, no more steps that can be taken
  defp take_step(_frequencies, _current, {_path, _flipped_path, 0, count}), do: count

  defp take_step(frequencies, current, {path, flipped_path, steps, count}) do
    current_pos = Map.fetch!(path, current)
    next = Map.fetch!(flipped_path, rem(current_pos + steps, 6))

    if next_count = Map.get(frequencies, next) do
      take_step(
        Map.delete(frequencies, next),
        next,
        {path, flipped_path, 6, count + steps + (next_count - 1) * 6}
      )
    else
      take_step(frequencies, current, {path, flipped_path, steps - 1, count})
    end
  end

  defp num_steps(current, next) when next > current, do: next - current
  defp num_steps(current, next), do: 6 - current + next

  defp path_positions() do
    "roygbv"
    |> String.graphemes()
    |> Enum.with_index()
    |> Map.new()
  end

  def part1_verify, do: input() |> part1()
  def part2_verify, do: input() |> part2()
end
