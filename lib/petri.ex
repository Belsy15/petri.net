defmodule Petri do

  # preset: lugares antes de la transición
  def preset(f, n) do
    f
    |> Enum.filter(fn [a, b] -> b == n end)
    |> Enum.map(fn [a, _] -> a end)
    |> MapSet.new()
  end

  # postset: lugares después de la transición
  def postset(f, n) do
    f
    |> Enum.filter(fn [a, b] -> a == n end)
    |> Enum.map(fn [_, b] -> b end)
    |> MapSet.new()
  end

  # verifica si la transición está habilitada
  def is_enabled(f, n, m) do
    MapSet.subset?(preset(f, n), m)
  end

  # ejecutar transición
  def fire(f, n, m) do
    if is_enabled(f, n, m) do
      MapSet.union(
        MapSet.difference(m, preset(f, n)),
        postset(f, n)
      )
    else
      m
    end
  end

end
