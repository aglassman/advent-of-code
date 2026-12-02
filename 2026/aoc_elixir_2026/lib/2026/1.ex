import AOC

aoc 2026, 1 do
  def p1(input) do
    input
    |> String.split("\n")
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_i, c} -> c end, :desc)
    |> Enum.take(3)
    |> Enum.map(fn {i, _c} -> String.to_integer(i) end)
    |> Enum.reduce(&*/2)
  end

  def p2(input) do
    input
    |> String.split("\n")
    |> Enum.frequencies()
    |> Enum.sort_by(fn {_i, c} -> c end)
    |> Enum.take(3)
    |> Enum.map(fn {i, _c} -> String.to_integer(i) end)
    |> Enum.reduce(&*/2)
  end
end
