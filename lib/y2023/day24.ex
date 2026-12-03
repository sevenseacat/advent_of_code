defmodule Y2023.Day24 do
  use Advent.Day, no: 24

  @zone {200_000_000_000_000, 400_000_000_000_000}

  def part1(input, zone \\ @zone) do
    Advent.combinations(input, 2)
    |> Enum.count(fn [a, b] ->
      valid_position_cross?(a, b, zone) && valid_time_cross?(a, b)
    end)
  end

  # @doc """
  # iex> Day24.part2("update or delete me")
  # "update or delete me"
  # """
  # def part2(input) do
  #   input
  # end

  @doc """
  https://en.wikipedia.org/wiki/Line%E2%80%93line_intersection#Given_two_points_on_each_line
  """
  def paths_cross?(a, b) do
    {{x1, y1}, {x2, y2}} = two_points_on_line(a)
    {{x3, y3}, {x4, y4}} = two_points_on_line(b)

    denominator = (x1 - x2) * (y3 - y4) - (y1 - y2) * (x3 - x4)

    if denominator == 0 do
      false
    else
      x = ((x1 * y2 - y1 * x2) * (x3 - x4) - (x1 - x2) * (x3 * y4 - y3 * x4)) / denominator
      y = ((x1 * y2 - y1 * x2) * (y3 - y4) - (y1 - y2) * (x3 * y4 - y3 * x4)) / denominator
      {x, y}
    end
  end

  def valid_position_cross?(a, b, {min, max}) do
    case paths_cross?(a, b) do
      {x, y} -> x >= min and x <= max and y >= min and y <= max
      _ -> false
    end
  end

  def valid_time_cross?(a, b) do
    case paths_cross?(a, b) do
      {x, _y} ->
        in_future?(a, x) && in_future?(b, x)

      _ ->
        false
    end
  end

  defp in_future?(a, x) do
    px = elem(a.position, 0)
    vx = elem(a.velocity, 0)

    (vx > 0 && x > px) || (vx < 0 && x < px)
  end

  defp two_points_on_line(%{position: {px, py, _pz}, velocity: {vx, vy, _vz}}) do
    {{px, py}, {px + vx, py + vy}}
  end

  @doc """
  iex> Day24.parse_input("19, 13, 30 @ -2,  1, -2\\n18, 19, 22 @ -1, -1, -2")
  [%{position: {19, 13, 30}, velocity: {-2, 1, -2}}, %{position: {18, 19, 22}, velocity: {-1, -1, -2}}]
  """
  def parse_input(input) do
    input
    |> String.split("\n", trim: true)
    |> Enum.map(fn row ->
      [px, py, pz, vx, vy, vz] =
        Regex.run(
          ~r/(\d+), (\d+), (\d+) @\s+(-?\d+),\s+(-?\d+),\s+(-?\d+)/,
          row,
          capture: :all_but_first
        )
        |> Enum.map(&String.to_integer/1)

      %{position: {px, py, pz}, velocity: {vx, vy, vz}}
    end)
  end

  def part1_verify, do: input() |> parse_input() |> part1()
  # def part2_verify, do: input() |> parse_input() |> part2()
end
