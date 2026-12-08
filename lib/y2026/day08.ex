defmodule Y2026.Day08 do
  use Advent.Day, no: 08

  @seed "gncqthjs"
  @password_start 1391
  @password_length 16

  @doc """
  iex> Day08.part1("abcde", 60, 8)
  "dceacbed"
  """
  def part1(seed \\ @seed, start \\ @password_start, length \\ @password_length) do
    loop(seed, start, length, 0, String.length(seed))
  end

  # @doc """
  # iex> Day08.part2("update or delete me")
  # "update or delete me"
  # """
  # def part2(input) do
  #   input
  # end

  def loop(seed, start, length, _index, current_length) when start + length <= current_length do
    String.slice(seed, start - 1, length)
  end

  def loop(seed, start, length, index, current_length) do
    to_add = String.slice(seed, index, index + 1) |> String.reverse()
    loop(seed <> to_add, start, length, index + 1, current_length + index + 1)
  end

  def part1_verify, do: part1()
  # def part2_verify, do: part2()
end
