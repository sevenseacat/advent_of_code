defmodule Y2026.Day04 do
  use Advent.Day, no: 04

  def part1(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.sum_by(&instructions_to_provide/1)
  end

  @doc """
  iex> Day04.part2("rro???g?g?????r???????g???yy?v?o???vb?g???y??v?or????r?o????????r??v?r")
  16
  """
  def part2(input) do
    input
    |> String.trim()
    |> String.replace("\n", "")
    |> instructions_to_provide()
  end

  @doc """
  We don't care about what the characters actually are - just how many we need.
  So this is really a constraint satisfaction problem.

  If a string of length 3 repeats over the string "o??v???y", it will have
  constraints added to it -
  - first character must be o
  - first character must be v because that's the first position repeated - not possible!
  - second character must be y because that's the second position repeated

  iex> Day04.instructions_to_provide("rgbrgbrgbr")
  3

  iex> Day04.instructions_to_provide("?rv")
  2

  iex> Day04.instructions_to_provide("o??v???y")
  5

  iex> Day04.instructions_to_provide("??bg?v??")
  4

  iex> Day04.instructions_to_provide("??b?????")
  1
  """
  def instructions_to_provide(string) do
    length = String.length(string)

    chars =
      String.graphemes(string)
      |> Enum.with_index()
      |> Enum.reject(fn {char, _index} -> char == "?" end)

    Enum.find(1..length, fn l ->
      constraints =
        Enum.reduce(chars, Map.new(), fn {char, index}, acc ->
          Map.update(acc, rem(index, l), MapSet.new([char]), &MapSet.put(&1, char))
        end)

      Enum.all?(constraints, fn {_num, possibles} -> MapSet.size(possibles) == 1 end)
    end)
  end

  def part1_verify, do: input() |> part1()
  def part2_verify, do: input() |> part2()
end
