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
    top_right_candidates =
      Enum.filter(grid, fn {a, b} -> b != col and a == row end)
      |> IO.inspect(label: :top_right_candidates)

    # Check if the grif also contains bottom left
    bottom_left_candidates =
      Enum.filter(grid, fn {a, b} -> a != row and b == col end)
      |> IO.inspect(label: :bottom_left_candidates)

    # bottom right corner where
    bottom_right_candidates =
      for {trr, trc} <- top_right_candidates,
          {blr, blc} <- bottom_left_candidates,
          trc - col == blr - row,
          trc > col,
          blr > row do
        Enum.filter(grid, fn {brr, brc} ->
          brr == blr and trc == brc and trr == row and blc == col
        end)
      end
      |> List.flatten()
      |> IO.inspect(label: :bottom_row_candidates)

    bottom_rights = bottom_right_candidates |> Enum.count() |> IO.inspect(label: :bottom_rights)

    if bottom_rights > 0 do
      acc + bottom_rights
    else
      acc
    end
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
