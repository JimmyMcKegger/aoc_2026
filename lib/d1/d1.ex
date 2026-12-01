defmodule Dusty_Shed do
  def p1(input \\ "sample.txt") do
    parse(input)
    |> Enum.sort(&biggest(&1, &2))
    |> multiply_first_three()
  end

  def p2(input \\ "sample.txt") do
    parse(input)
    |> Enum.sort(&smallest(&1, &2))
    |> multiply_first_three()
  end

  defp parse(file),
    do:
      Path.join(__DIR__, file)
      |> File.read!()
      |> String.split("\n", trim: true)
      |> Enum.map(&String.to_integer/1)
      |> Enum.frequencies()
      |> Enum.into([])

  defp biggest({_k, v}, {_k2, v2}), do: v >= v2

  defp smallest({_k, v}, {_k2, v2}), do: v <= v2

  defp multiply_first_three(enum),
    do:
      Enum.take(enum, 3)
      |> Enum.map(fn {k, _v} -> k end)
      |> Enum.product()
end
