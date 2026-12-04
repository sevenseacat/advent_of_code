defmodule Y2026.Day04 do
  use Advent.Day, no: 04

  def part1(input) do
    input
    |> Enum.map(&instructions_to_provide/1)
    |> Enum.sum_by(&String.length/1)
  end

  # @doc """
  # iex> Day04.part2("update or delete me")
  # "update or delete me"
  # """
  # def part2(input) do
  #   input
  # end

  @doc """
  iex> Day04.instructions_to_provide("rgbrgbrgbr")
  "rgb"

  iex> Day04.instructions_to_provide("?rv")
  "vr"

  iex> Day04.instructions_to_provide("o??v???y")
  "ooyvo" # ovyvo also valid

  iex> Day04.instructions_to_provide("??bg?v??")
  "bvbg"

  iex> Day04.instructions_to_provide("??b?????")
  "b"
  """
  def instructions_to_provide(string) do
    # The minimum number of instructions to provide is the number of unique
    # valid chars in the provided string
    # And the only characters we need to provide are those valid chars, limiting
    # the BFS search space
    chars = String.replace(string, "?", "") |> String.graphemes() |> Enum.uniq()

    if chars == [] do
      # Any single character can be repeated to make the whole string
      "r"
    else
      length = String.length(string)

      queue = add_to_queue(PriorityQueue.new(), "", string, chars)
      do_search(PriorityQueue.pop(queue), string, chars, length)
    end
  end

  defp add_to_queue(queue, so_far, string, valid_chars) do
    index = String.length(so_far)
    char = String.at(string, index)

    case char do
      nil ->
        raise "Length of string exceeded!!"

      "?" ->
        Enum.reduce(valid_chars, queue, fn valid_char, queue ->
          PriorityQueue.push(queue, so_far <> valid_char, index)
        end)

      char ->
        PriorityQueue.push(queue, so_far <> char, index)
    end
  end

  defp do_search({:empty, _queue}, string, _valid_chars, _length) do
    raise "No valid matches found for string #{string}!"
  end

  defp do_search({{:value, maybe}, queue}, string, valid_chars, length) do
    index = String.length(maybe)
    mult = div(length, index) + 1

    case error_in_string_at(string, String.duplicate(maybe, mult), 0) do
      nil ->
        # Winner!
        maybe

      val when val < index ->
        # This is a dead end, move to the next one
        do_search(PriorityQueue.pop(queue), string, valid_chars, length)

      _ ->
        add_to_queue(queue, maybe, string, valid_chars)
        |> PriorityQueue.pop()
        |> do_search(string, valid_chars, length)
    end
  end

  defp error_in_string_at("", _, _index), do: nil

  defp error_in_string_at(
         <<str1::binary-1, string::binary>>,
         <<maybe1::binary-1, maybe::binary>>,
         index
       ) do
    if str1 == "?" || str1 == maybe1 do
      error_in_string_at(string, maybe, index + 1)
    else
      index
    end
  end

  def parse_input(input) do
    String.split(input, "\n", trim: true)
  end

  def part1_verify, do: input() |> parse_input() |> part1()
  # def part2_verify, do: input() |> parse_input() |> part2()
end
