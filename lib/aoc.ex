defmodule AoC do
  @moduledoc """
  Documentation for `AoC`.
  """

  def runner(year, day, part) do
    input =
      apply(String.to_existing_atom("Elixir.AoC.Year#{year}.Day#{day}"), :import, [
        "input/#{year}/input_day#{String.pad_leading("#{day}", 2, "0")}.txt"
      ])

    apply(
      String.to_existing_atom("Elixir.AoC.Year#{year}.Day#{day}"),
      String.to_existing_atom("task#{part}"),
      [input]
    )
  end
end
