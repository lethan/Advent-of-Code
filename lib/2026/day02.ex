defmodule AoC.Year2026.Day2 do
  def import(file) do
    {:ok, content} = File.read(file)

    content
    |> String.trim()
    |> String.graphemes()
    |> Enum.map(fn x -> case x do
        "r" -> 0
        "o" -> 1
        "y" -> 2
        "g" -> 3
        "b" -> 4
        "v" -> 5
      end
    end)
  end

  defp distance(positions, postion \\ 0, distance \\ 0)
  defp distance([], _, distance), do: distance
  defp distance([p | ps], position, distance) do
    distance = if p == position, do: distance + 6, else: distance
    distance = distance + rem(p - position + 6, 6)
    distance(ps, p, distance)
  end

  defp max_distance(positions) do
    positions =  Enum.frequencies(positions)
    max_distance(positions, 0, 0)
  end


  defp max_distance([], _, distance), do: distance
  defp max_distance(positions, position, distance) do
    [{p, count} | rest] = positions
    |> Enum.sort_by(fn {p, _} -> rem(p - position + 6, 6) + if(p == position, do: 6, else: 0) end, :desc)

    max_distance(rest, p, distance + (count - 1)*6 + rem(p - position + 6, 6) + if(p == position, do: 6, else: 0))
  end

  def task1(input) do
    input
    |> distance()
  end

  def task2(input) do
    input
    |> max_distance()
  end
end

# input = AoC.Year2026.Day2.import("input/2026/input_day02.txt")

# input
# |> AoC.Year2026.Day2.task1()
# |> IO.puts()

# input
# |> AoC.Year2026.Day2.task2()
# |> IO.puts()
