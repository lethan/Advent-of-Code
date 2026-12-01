defmodule AoC.Year2026.Day1 do
  def import(file) do
    {:ok, content} = File.read(file)

    content
    |> String.split("\n", trim: true)
    |> Enum.map(&String.to_integer/1)
  end

  def task1(input) do
    input
    |> Enum.frequencies()
    |> Enum.sort(fn {_, a}, {_, b} -> a >= b end)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {a, _}, acc -> acc * a end)
  end

  def task2(input) do
    input
    |> Enum.frequencies()
    |> Enum.sort(fn {_, a}, {_, b} -> a < b end)
    |> Enum.take(3)
    |> Enum.reduce(1, fn {a, _}, acc -> acc * a end)
  end
end

# input = AoC.Year2026.Day1.import("input/2026/input_day01.txt")

# input
# |> AoC.Year2026.Day1.task1()
# |> IO.puts()

# input
# |> AoC.Year2026.Day1.task2()
# |> IO.puts()
