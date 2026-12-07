defmodule Aoc2026.Day01 do
  def n_least_or_most_common(id_list, n, sort) when sort == :desc or sort == :asc do
    id_list
    |> Enum.frequencies()
    |> Enum.into([])
    |> Enum.sort_by(fn {_id, count} -> count end, sort)
    |> Enum.take(n)
    |> Enum.map(fn { id, _ } -> id end)
    |> Enum.map(&String.to_integer/1)
  end

  def n_most_common(id_list, n) do
    n_least_or_most_common(id_list, n, :desc)
  end

  def n_least_common(id_list, n) do
    n_least_or_most_common(id_list, n, :asc)
  end


  def part_1(input) do
    input
    |> n_most_common(3)
    |> Enum.reduce(&*/2)
  end

  def part_2(input) do
    input
    |> n_least_common(3)
    |> Enum.reduce(&*/2)
  end
end
