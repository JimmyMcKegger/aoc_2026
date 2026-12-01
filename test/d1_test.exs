defmodule Dusty_ShedTest do
  use ExUnit.Case
  doctest Dusty_Shed

  test "p1 returns the sample result" do
    assert Dusty_Shed.p1("sample.txt") == 186276
  end
end
