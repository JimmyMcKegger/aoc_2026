defmodule Fulminating_Farmland do
  def p1(input \\ "sample.txt") do
    waypoints = ~w(r o y g b v)a
    program = read(input)

    Enum.reduce(program, {0, 0}, &collect_thunder(&1, &2, waypoints)) |> elem(1)
  end

  defp collect_thunder(next, {position, total}, waypoints) do
    next = find_index(waypoints, next)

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

  defp find_index(waypoints, waypoint) do
    Enum.find_index(waypoints, fn candidate -> candidate == waypoint end)
  end

  defp read(file) do
    Path.join(__DIR__, file)
    |> File.read!()
    |> String.graphemes()
    |> Enum.map(&String.to_atom/1)
  end
end
