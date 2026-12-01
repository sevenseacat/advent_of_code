defmodule Y2024.Day25 do
  use Advent.Day, no: 25

  def part1(%{key: keys, lock: locks}) do
    keys
    |> Enum.reduce(0, fn key, acc ->
      Enum.reduce(locks, acc, fn lock, acc ->
        if overlap?(key, lock) do
          acc
        else
          acc + 1
        end
      end)
    end)
  end

  @doc """
  iex> Day25.overlap?([0,5,3,4,3], [5,0,2,1,3])
  true

  iex> Day25.overlap?([0,5,3,4,3], [4,3,4,0,2])
  true

  iex> Day25.overlap?([0,5,3,4,3], [3,0,2,0,1])
  false
  """
  def overlap?([], []), do: false

  def overlap?([k | key], [l | lock]) do
    k + l >= 6 || overlap?(key, lock)
  end

  def parse_input(input) do
    input
    |> String.split("\n\n", trim: true)
    |> Enum.map(&String.split(&1, "\n", trim: true))
    |> Enum.reduce(%{key: [], lock: []}, fn obj, acc ->
      heights =
        Enum.map(obj, &String.graphemes/1)
        |> Advent.transpose()
        |> Enum.map(fn row -> Enum.count(row, &(&1 == "#")) - 1 end)

      Map.update!(acc, object_type(obj), &[heights | &1])
    end)
  end

  defp object_type([top | _]) do
    if String.contains?(top, ".") do
      :key
    else
      :lock
    end
  end

  def part1_verify, do: input() |> parse_input() |> part1()
end
