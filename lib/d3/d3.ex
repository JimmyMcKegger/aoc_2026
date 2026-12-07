defmodule Foggy_Forest do
  def p1(file \\ "sample.txt") do
    read(file)
    |> corner_coordinates()
    |> IO.inspect(label: :grid)
    |> count_squares()
  end

  defp count_squares(grid) do
    Enum.reduce(grid, 0, &square_counter(&1, &2, grid))
  end

  defp square_counter({row, col}, acc, grid) do
    IO.inspect({row, col}, label: :curent_position)

    # check for any top right corner candidates

    # Check if the grif also contains bottom left and right corners.

    acc
  end

  defp corner_coordinates(list) do
    for {line, row} <- Enum.with_index(list),
        {char, col} <- Enum.with_index(String.graphemes(line)),
        char == "#" do
      {row, col}
    end
    |> Enum.reject(&is_nil(&1))
  end

  defp read(file),
    do:
      Path.join(__DIR__, file)
      |> File.read!()
      |> String.trim()
      |> String.split("\n")
end
