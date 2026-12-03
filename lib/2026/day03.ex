defmodule AoC.Year2026.Day3 do
  def import(file) do
    {:ok, content} = File.read(file)

    content
    |> String.split("\n", trim: true)
    |> Enum.with_index()
    |> Enum.reduce(%{}, fn {str, row}, acc ->
      str
      |> String.graphemes()
      |> Enum.with_index()
      |> Enum.reduce(acc, fn {symbol, column}, acc ->
        case symbol do
          "." -> acc
          "#" -> Map.put(acc, {column, row}, :corner)
        end
      end)
    end)
  end

  defp number_squares(map) do
    map
    |> Enum.reduce(0, fn {{x, y}, _}, acc ->
      map
      |> Enum.filter(fn {{x1, y1}, _} -> x1 > x and y1 == y end)
      |> Enum.reduce(acc, fn {{x1, _}, _}, acc ->
        diff = x1 - x
        if Map.get(map, {x, y + diff}) == :corner and Map.get(map, {x + diff, y + diff}) == :corner do
          acc + 1
        else
          acc
        end
      end)
    end)
  end

  defp number_rotated_squares(map) do
    map
    |> Enum.reduce(0, fn {{x, y}, _}, acc ->
      map
      |> Enum.filter(fn {{x1, y1}, _} -> x1 > x and y1 >= y end)
      |> Enum.reduce(acc, fn {{x1, y1}, _}, acc ->
        diff_x = x1 - x
        diff_y = y1 - y
        if Map.get(map, {x - diff_y, y + diff_x}) == :corner and Map.get(map, {x1 - diff_y, y1 + diff_x}) == :corner do
          acc + 1
        else
          acc
        end
      end)
    end)
  end

  def task1(input) do
    input
    |> number_squares()
  end

  def task2(input) do
    input
    |> number_rotated_squares()
  end
end

# input = AoC.Year2026.Day3.import("input/2026/input_day03.txt")

# input
# |> AoC.Year2026.Day3.task1()
# |> IO.puts()

# input
# |> AoC.Year2026.Day3.task2()
# |> IO.puts()
