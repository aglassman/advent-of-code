import AOC

aoc 2025, 4 do
  def p1(input) do
    grid = grid(input)

    for {pos, "@"} <- grid, surrounding_roll_count(grid, pos) < 4, reduce: 0 do
      acc -> acc + 1
    end
  end

  @neighbours [{-1, -1}, {-1, 0}, {-1, 1}, {0, -1}, {0, 1}, {1, -1}, {1, 0}, {1, 1}]

  def surrounding_roll_count(grid, {x, y}) do
    for {dx, dy} <- @neighbours, Map.get(grid, {x + dx, y + dy}) == "@", reduce: 0 do
      acc -> acc + 1
    end
  end

  def p2(input) do
    input
    |> grid()
    |> remove_rolls()
    |> Enum.count()
  end

  def remove_rolls(grid, removed \\ []) do
    for {pos, "@"} <- grid, surrounding_roll_count(grid, pos) < 4 do
      pos
    end
    |> case do
      [] ->
        removed

      to_remove ->
        to_remove
        |> Enum.reduce(grid, fn {pos, _}, grid -> Map.put(grid, pos, ".") end)
        |> remove_rolls(removed ++ to_remove)
    end
  end

  def grid(input) do
    lines =
      input
      |> String.split("\n")
      |> Enum.map(fn line ->
        line
        |> String.graphemes()
      end)

    for {line, y} <- Enum.with_index(lines), {v, x} <- Enum.with_index(line), into: %{} do
      {{x, y}, v}
    end
  end
end
