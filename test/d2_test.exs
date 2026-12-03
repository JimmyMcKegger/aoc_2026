defmodule Fulminating_FarmlandTest do
  use ExUnit.Case
  doctest Fulminating_Farmland

  test "p1 obbvb returns 16" do
    assert Fulminating_Farmland.p1("sample.txt") == 16
  end

  # test "p2 returns smallest result" do
  #  assert Fulminating_FarmlandTest.p2("sample.txt") == 193_050
  # end
end
