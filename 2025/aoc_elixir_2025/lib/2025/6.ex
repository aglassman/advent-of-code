import AOC

aoc 2025, 6 do
  def p1(input) do
    input
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&Regex.scan(~r/\d+|[\*\+]/, &1))
    |> Enum.zip()
    |> Enum.map(& &1 |> Tuple.to_list() |> Enum.reverse())
    |> Enum.map(fn
      [["+"] | numbers] ->
        numbers
        |> Enum.map(fn [i] -> String.to_integer(i) end)
        |> Enum.reduce(&Kernel.+/2)
      [["*"] | numbers] ->
        numbers
        |> Enum.map(fn [i] -> String.to_integer(i) end)
        |> Enum.reduce(&Kernel.*/2)
    end)
    |> Enum.sum()
  end

  def p2(input) do
    input
    |> String.trim()
    |> String.split("\n")
    |> Enum.map(&Regex.scan(~r/\s+\d+\s+|[\*\+]/, &1))
    |> Enum.zip()
    |> Enum.map(& &1 |> Tuple.to_list() |> Enum.reverse())
    |> Enum.map(fn
      [["+"] | numbers] ->
        numbers |> transpose_to_numbers() |> Enum.reduce(&Kernel.+/2)

      [["*"] | numbers] ->
        numbers |> transpose_to_numbers() |> Enum.reduce(&Kernel.*/2)
    end)
    |> Enum.sum()
  end

  def transpose_to_numbers(sparse) do
    sparse
    |> Enum.map(fn [s] -> String.graphemes(s) end)
    |> Enum.zip()
    |> Enum.map(fn n ->
      Tuple.to_list(n)
      |> Enum.join()
      |> String.trim()
    end)
    |> Enum.reject(& &1 == "")
    |> Enum.map(&String.to_integer/1)
    |> dbg()
  end
end
