defmodule Fulminating_Farmland do
  @waypoints ~w(r o y g b v)a
  def p1(input \\ "sample.txt") do
    program = read(input)

    Enum.reduce(program, {0, 0}, &collect_thunder(&1, &2)) |> elem(1)
  end

  def p2(input \\ "sample2.txt") do
    new_program = read(input) |> Enum.frequencies() |> longest_thunder_route()

    Enum.reduce(new_program, {0, 0}, &collect_thunder(&1, &2)) |> elem(1)
  end

  defp longest_thunder_route(freqs) do
    [:r | rest] = @waypoints
    order = [:r | Enum.reverse(rest)]

    Enum.flat_map(order, fn colour ->
      List.duplicate(colour, Map.get(freqs, colour, 0))
    end)
  end

  defp collect_thunder(next, {position, total}) do
    next = find_index(next)

    distance = abs(next - position)

    result =
      cond do
        position == next ->
          total + 6

        position < next ->
          total + distance

        true ->
          total + (6 - distance)
      end

    {next, result}
  end

  defp find_index(waypoint),
    do: Enum.find_index(@waypoints, fn candidate -> candidate == waypoint end)

  defp read(file),
    do:
      Path.join(__DIR__, file)
      |> File.read!()
      |> String.trim()
      |> String.graphemes()
      |> Enum.map(&String.to_atom/1)
end
