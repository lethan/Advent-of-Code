defmodule AoC.Year2026.Day4 do
  def import(file) do
    {:ok, content} = File.read(file)

    content
    |> String.split("\n", trim: true)
    |> Enum.map(fn str ->
      str
      |> String.graphemes()
      |> Enum.map(fn chr ->
        case chr do
          "r" -> :red
          "o" -> :orange
          "y" -> :yellow
          "g" -> :green
          "b" -> :blue
          "v" -> :violet
          "?" -> :unknown
        end
      end)
    end)
  end

  defp instruction_length(barcode) do
    barcode
    |> Enum.with_index()
    |> Enum.reduce(%{}, fn {color, index}, acc ->
      if color == :unknown do
        acc
      else
        Map.update(acc, color, [index], fn indices -> [index | indices] end)
      end
    end)
    |> instruction_length(1)
  end

  defp instruction_length(barcode, length) do
    barcode
    |> Enum.map(fn {_, indices} ->
      indices
      |> Enum.reduce(MapSet.new(), fn index, acc -> MapSet.put(acc, rem(index, length)) end)
    end)
    |> Enum.reduce(MapSet.new(), fn indices, acc ->
      if acc == :error do
        :error
      else
        if MapSet.disjoint?(indices, acc) do
          MapSet.union(indices, acc)
        else
          :error
        end
      end
    end)
    |> case do
      :error -> instruction_length(barcode, length + 1)
      _ -> length
    end
  end

  def task1(input) do
    input
    |> Enum.map(&instruction_length/1)
    |> Enum.sum()
  end

  def task2(input) do
    input
    |> List.flatten()
    |> instruction_length()
  end
end

# input = AoC.Year2026.Day4.import("input/2026/input_day04.txt")

# input
# |> AoC.Year2026.Day4.task1()
# |> IO.puts()

# input
# |> AoC.Year2026.Day4.task2()
# |> IO.puts()
