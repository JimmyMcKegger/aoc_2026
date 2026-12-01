defmodule Dusty_Shed do
  def p1(input \\ "sample.txt") do
    parse(input)
    |> Enum.frequencies()
    |> Enum.into([])
    |> Enum.sort(fn {_k, v}, {_k2, v2} -> v >= v2 end)
    |> Enum.take(3)
    |> Enum.map(fn {k, _v} -> k end)
    |> Enum.product()
  end

  def p2(input \\ "sample.txt") do
    parse(input)
    |> Enum.frequencies()
    |> Enum.into([])
    |> Enum.sort(fn {_k, v}, {_k2, v2} -> v <= v2 end)
    |> Enum.take(3)
    |> Enum.map(fn {k, _v} -> k end)
    |> Enum.product()
  end

  defp parse(file) do
    Path.join(__DIR__, file)
    |> File.read!()
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
  end
end
