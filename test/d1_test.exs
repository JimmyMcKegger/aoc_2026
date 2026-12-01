defmodule Dusty_ShedTest do
  use ExUnit.Case
  doctest Dusty_Shed

  test "p1 returns the largest result" do
    assert Dusty_Shed.p1("sample.txt") == 186_276
  end

  test "p2 returns smallest result" do
    assert Dusty_Shed.p2("sample.txt") == 193_050
  end
end
