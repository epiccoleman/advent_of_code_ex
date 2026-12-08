defmodule Aoc2026.Day02 do
  @distances %{
      {"r", "o"} => 1,
      {"r", "y"} => 2,
      {"r", "g"} => 3,
      {"r", "b"} => 4,
      {"r", "v"} => 5,
      {"r", "r"} => 6,

      {"o", "y"} => 1,
      {"o", "g"} => 2,
      {"o", "b"} => 3,
      {"o", "v"} => 4,
      {"o", "r"} => 5,
      {"o", "o"} => 6,

      {"y", "g"} => 1,
      {"y", "b"} => 2,
      {"y", "v"} => 3,
      {"y", "r"} => 4,
      {"y", "o"} => 5,
      {"y", "y"} => 6,

      {"g", "b"} => 1,
      {"g", "v"} => 2,
      {"g", "r"} => 3,
      {"g", "o"} => 4,
      {"g", "y"} => 5,
      {"g", "g"} => 6,

      {"b", "v"} => 1,
      {"b", "r"} => 2,
      {"b", "o"} => 3,
      {"b", "y"} => 4,
      {"b", "g"} => 5,
      {"b", "b"} => 6,

      {"v", "r"} => 1,
      {"v", "o"} => 2,
      {"v", "y"} => 3,
      {"v", "g"} => 4,
      {"v", "b"} => 5,
      {"v", "v"} => 6
    }

  def distances() do
    @distances
  end

  def run_program(program_str) do
    {_final_position, distance} = program_str
    |> String.split("", trim: true)
    |> Enum.reduce({"r", 0}, fn next, {current, distance} ->
      instruction = {current, next}
      new_distance = distance + @distances[instruction]
      {next, new_distance}
    end)

    distance
  end

  # ok. so i think i've got an alg in mind here. it's basically spelled out in the problem,
  # though i do wonder if there's a trick here. but the naive version is basically:
  # count up the positions we've got
  # for any given current pos, pick the maximal distance
  #   unless there's none left, in which case, take the next max, and so on
  # and rearrange the string, that way.

  # which is gonna be kinda annoying to write, in elixir


  # ok - i'm midway through writing this and i think there might just be a sort, actually?
  # like i'm doing all this stuff with a loop, right? but don't i just want to basically use all
  # my rs right from the jump, and then all my vs, and so forth?

  # i'm gonna keep going this way, maybe we'll benchmark, but i think that's right. from wherever you
  # are, you always want to just use the farthest thing. the loop might still be sensible
  # to catch ... something? some case where that's not true?

  # but look at the first example:

  # vrvbvg - goes to - rvvvbg

  # the order is just the same as the priority list for "r" - rvbg

  # and that seems correct, that you basically use them in that order. you'll always maximize
  # distance by going as far as you can ... per letter.

  # so anyway, we'll try finishing this loop version, but i bet i'm overthinking it.
  # i bet i can literally just sort the whole input by that order for r

  @maximize_map %{
    "b" => ["b", "g", "y", "o", "r", "v"],
    "g" => ["g", "y", "o", "r", "v", "b"],
    "o" => ["o", "r", "v", "b", "g", "y"],
    "r" => ["r", "v", "b", "g", "y", "o"],
    "v" => ["v", "b", "g", "y", "o", "r"],
    "y" => ["y", "o", "r", "v", "b", "g"]
  }

  @doc """
  pick the best instruction from the available counts
  """
  def select_best_instruction(current, counts) do
    priorities = @maximize_map[current]
    priorities
    |> Enum.reduce_while(priorities, fn _x, [candidate | rest]  ->
      # this may not actually be a problem?
      # later: yes, not a problem, just need to {:cont, rest} if that happens
      # if counts[candidate] == nil do
      #   throw("you fucked up!")
      # end



      # if Enum.empty?(rest) and counts[candidate] == 0 do
      #   # using reduce instead of reduce_while, i _think_ should mean we don't hit this?
      #   {:halt, :done}
      # end

      cond do
        counts[candidate] == nil -> {:cont, rest}
        counts[candidate] > 0 -> {:halt, candidate}
        Enum.empty?(rest) and counts[candidate] == 0 -> {:halt, :done}
        true -> {:cont, rest}
      end
    end)
  end

  def maximize_program(program_str) do
    # we wrote it incorrectly, as a joke
    program = program_str
      |> String.split("", trim: true)

    counts =
      program
      |> Enum.frequencies()

    {_, maxxed, _} = Enum.reduce(program, {"r", "", counts}, fn _x, {current, acc_str, counts} ->
      next = select_best_instruction(current, counts)
      if next == :done do
        throw("you were wrong")
      end

      new_counts = Map.update(counts, next, "oops", fn k -> k - 1 end)

      {next, acc_str <> next, new_counts}

    end)

    maxxed
  end

  def maximize_by_sort(program_str) do
    program_str
    |> String.split("", trim: true)
    |> Enum.sort_by(fn
        "r" -> 1
        "v" -> 2
        "b" -> 3
        "g" -> 4
        "y" -> 5
        "o" -> 6
    end)
    |> Enum.join()
  end

  def part_1(input) do
    run_program(input)
  end

  def part_2_dumb(input) do
    input
    |> maximize_program()
    |> run_program()
  end

  def part_2_smart(input) do
    input
    |> maximize_by_sort()
    |> run_program()
  end
end
