defmodule PetriNetTest do
  use ExUnit.Case

  test "fire transition A" do

    edges = Example.ex1l()
    marking = MapSet.new([:p0])

    result = Petri.fire(edges, :a, marking)

    assert result == MapSet.new([:p1, :p2])

  end
end
