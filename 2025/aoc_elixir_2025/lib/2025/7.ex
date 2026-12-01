import AOC

aoc 2025, 7 do
  def p1(input) do
    {m, w, h} = manifold(input)

    {start, _} = Enum.find(m, fn {_, v} -> v == "S" end)

    {_, _, splits} = Enum.reduce(1..h, {m, [start], 0}, fn y, {m, beams, splits} ->
      Enum.reduce(beams, m, fn {bx, by}, m ->

      end)
    end)

    splits
  end

  def p2(input) do
    manifold(input)
  end

  def manifold(input) do
    lines =
      input
      |> String.split("\n")
      |> Enum.map(fn line ->
        line
        |> String.graphemes()
      end)

    width = length(lines)
    height = lines |> List.first() |> length()

    m = for {line, y} <- Enum.with_index(lines), {v, x} <- Enum.with_index(line), into: %{} do
      {{x, y}, v}
    end

    {m, width, height}
  end
end
