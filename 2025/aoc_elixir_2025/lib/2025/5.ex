import AOC

aoc 2025, 5 do
  def p1(input) do
    {ranges, ids} = parse(input)

    ids
    |> Enum.filter(&Enum.find(ranges, fn range -> &1 in range end))
    |> Enum.count()
  end

  def p2(input) do
    {ranges, _ids} = parse(input)

    ranges
    |> Enum.sort_by(&Enum.min/1)
    |> Enum.reduce([], fn
      range, [] ->
        [range]

      r1, [r2 | t] = acc ->
        if Range.disjoint?(r1, r2) do
          [r1 | acc]
        else
          [merge_ranges(r1, r2) | t]
        end
    end)
    |> Enum.map(&Range.size/1)
    |> Enum.sum()
  end

  def merge_ranges(a, b) do
    c = Range.new(Enum.min([Enum.min(a), Enum.min(b)]), Enum.max([Enum.max(a), Enum.max(b)]))
    dbg({a, b, c})
    c
  end

  def parse(input) do
    [ranges, ids] = String.split(input, "\n\n")

    {
      ranges
      |> String.split("\n")
      |> Enum.map(&String.split(&1, "-"))
      |> Enum.map(fn [a, b] -> Range.new(String.to_integer(a), String.to_integer(b)) end),
      ids
      |> String.split("\n")
      |> Enum.map(&String.to_integer/1)
    }
  end
end
