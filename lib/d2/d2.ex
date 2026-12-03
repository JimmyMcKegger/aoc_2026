defmodule Fulminating_Farmland do
  def p1(input \\ "sample.txt") do
    waypoints = ~w(r o y g b v)a
    program = read(input)

    Enum.reduce(program, {0, 0}, &collect_thunder(&1, &2, waypoints)) |> elem(1)
  end

  def p2(input \\ "sample2.txt") do
    waypoints = ~w(r o y g b v)a |> IO.inspect(label: :waypoints)

    program = read(input) |> IO.inspect(label: :program)
    freqs = Enum.frequencies(program) |> IO.inspect(label: :freqs)

    new_program = longest_thunder_route(waypoints, freqs)

    Enum.reduce(new_program, {0, 0}, &collect_thunder(&1, &2, waypoints)) |> elem(1)
  end

  defp longest_thunder_route(wpts, freqs) do
    [:r | rest] = wpts
    order = [:r | Enum.reverse(rest)]

    Enum.flat_map(order, fn colour ->
      List.duplicate(colour, Map.get(freqs, colour, 0))
    end)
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
    |> String.trim()
    |> String.graphemes()
    |> Enum.map(&String.to_atom/1)
  end
end
