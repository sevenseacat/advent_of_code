defmodule Y2017.Day05 do
  use Advent.Day, no: 05

  @doc """
  iex> Day05.part1([0, 3, 0, 1, -3])
  5
  """
  def part1(input) do
    input
    |> :array.from_list()
    |> do_jumps(0, length(input), 0, &add_one/1)
  end

  @doc """
  iex> Day05.part2([0, 3, 0, 1, -3])
  10
  """
  def part2(input) do
    input
    |> :array.from_list()
    |> do_jumps(0, length(input), 0, &add_or_subtract/1)
  end

  defp do_jumps(_, position, length, move_no, _) when position >= length, do: move_no

  defp do_jumps(input, position, length, move_no, fun) do
    {next_input, next_position} = next_jump(input, position, fun)
    do_jumps(next_input, next_position, length, move_no + 1, fun)
  end

  @doc """
  iex> Day05.next_jump(:array.from_list([0, 3, 0, 1, -3]), 0, &Day05.add_one/1) |> Day05.to_list()
  {[1, 3, 0, 1, -3], 0}

  iex> Day05.next_jump(:array.from_list([1, 3, 0, 1, -3]), 0, &Day05.add_one/1) |> Day05.to_list()
  {[2, 3, 0, 1, -3], 1}

  iex> Day05.next_jump(:array.from_list([2, 3, 0, 1, -3]), 1, &Day05.add_one/1) |> Day05.to_list()
  {[2, 4, 0, 1, -3], 4}

  iex> Day05.next_jump(:array.from_list([2, 4, 0, 1, -3]), 4, &Day05.add_one/1) |> Day05.to_list()
  {[2, 4, 0, 1, -2], 1}

  iex> Day05.next_jump(:array.from_list([2, 4, 0, 1, -2]), 1, &Day05.add_one/1) |> Day05.to_list()
  {[2, 5, 0, 1, -2], 5}
  """
  def next_jump(input, position, fun) do
    move = :array.get(position, input)
    new_input = :array.set(position, fun.(move), input)

    {new_input, position + move}
  end

  def to_list({array, position}) do
    {:array.to_list(array), position}
  end

  def add_one(move), do: move + 1

  def add_or_subtract(move) do
    case move >= 3 do
      true -> move - 1
      false -> move + 1
    end
  end

  def parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
  end

  def part1_verify, do: input() |> parse_input() |> part1()
  def part2_verify, do: input() |> parse_input() |> part2()
end
