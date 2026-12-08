defmodule Y2026.Day08 do
  use Advent.Day, no: 08

  @seed "gncqthjs"
  @password_start 1391
  @password_length 16

  @doc """
  iex> Day08.parts("abcde", 60, 8, 0)
  "dceacbed"

  iex> Day08.parts("abcde", 60, 8)
  "edebcaac"
  """
  def parts(
        seed \\ @seed,
        start \\ @password_start,
        length \\ @password_length,
        offset \\ 100_000_000_000_000
      ) do
    # There has to be some formula for which letter goes in which place, and
    # it will have to depend on the length of the initial seed.
    #
    # It's related to triangular numbers!!! That was a puzzle piece clicking
    # into place when I googled "factorials but addition" to figure out the pattern
    # between the step number, and the final position in the string.
    seed_length = String.length(seed)

    for num <- (start + offset)..(start + offset + length - 1) do
      String.at(seed, index(num, seed_length) - 1)
    end
    |> Enum.join("")
  end

  @doc """
  iex> Day08.index(14, 5)
  5
  """
  def index(position, max_val) do
    # Ignore the first #{max_val}, that's the initial string
    do_index(position - max_val, max_val)
  end

  defp do_index(position, max_val) do
    # We need to know what iteration of the loop we are in - the next
    # triangular number index bigger than the current position
    # I ran this through with a few sample numbers, such as parent string position 14
    # That makes:
    # * position here 9,
    # * t_index 4 (4th step of the process),
    # * offset 1 (one less than T4 which is 10, to get the reversing string bit)
    # * index 5 (5th character of seed string)
    t_index =
      ((:math.sqrt(position * 8 + 1) - 1) * 1.0 / 2.0)
      |> ceil()

    next_t_number = div((t_index + 1) * t_index, 2)

    offset = next_t_number - position
    index = t_index + offset

    if index > max_val do
      index(t_index + offset, max_val)
    else
      index
    end
  end

  def part1_verify, do: parts(@seed, @password_start, @password_length, 0)
  def part2_verify, do: parts()
end
