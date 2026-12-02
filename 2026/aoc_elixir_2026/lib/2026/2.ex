import AOC

aoc 2026, 2 do
  def p1(input) do
    input
    |> String.graphemes()
    |> distance()
  end

  def p2(input) do
    program_frequencies = input
    |> String.graphemes()
    |> Enum.frequencies()

    ~w(o y g b v r)
    |> Enum.reverse()
    |> Enum.map(fn stop ->
      with count when is_integer(count) <- program_frequencies[stop] do
        for _ <- 1..count, do: stop
      end
    end)
    |> List.flatten()
    |> Enum.reject(&is_nil/1)
    |> distance()
  end

  def distance(program) do
    ~w(o y g b v r)
    |> Stream.cycle()
    |> Enum.reduce_while({program, 0}, fn
      _, {[], distance} ->
        {:halt, distance}
      waypoint, {[waypoint | program], distance} ->
        {:cont, {program, distance + 1}}
      waypoint, {program, distance} ->
        {:cont, {program, distance + 1}}
    end)
  end
end
