defmodule Aoc2026.Day02Test do
  use ExUnit.Case
  import Checkov
  import AocUtils.FileUtils
  import Aoc2026.Day02

 test "maximize map checker" do
  # this is just a little test program to make sure my manual rotations were right,
  # doesn't really do anything useful once we've done the pre-calculation, but it's
  # substantial enough I thought i'd keep it around
  distances = distances()

  maximize_map = %{
    "r" => "rvbgyo",
    "o" => "orvbgy",
    "y" => "yorvbg",
    "g" => "gyorvb",
    "b" => "bgyorv",
    "v" => "vbgyor",
  }

  test_values = maximize_map
  |> Enum.map( fn {k, str} -> {k, String.split(str, "", trim: true)} end)
  |> Enum.map(fn {k, targets} ->
    targets
    |> Enum.map(fn target -> distances[{k, target}] end)
  end)

  assert(test_values ==
    [
      [6, 5, 4, 3, 2, 1],
      [6, 5, 4, 3, 2, 1],
      [6, 5, 4, 3, 2, 1],
      [6, 5, 4, 3, 2, 1],
      [6, 5, 4, 3, 2, 1],
      [6, 5, 4, 3, 2, 1]
    ])

 end

 data_test "part 1 small" do
    assert run_program(program) == distance

    where [
      [:program, :distance],
      ["roygbv", 11],
      ["vbgyor", 30],
      ["vvvvvv", 35]
    ]
  end

  test "Part 1" do
   input = get_file_as_strings("./test/aoc_2026/day02/input.txt") |> hd
   assert part_1(input) == 3969
  end

  test "select_best_instruction - ideal" do
    current = "r"
    counts = %{ "r" => 1, "o" => 0, "b" => 0}

    assert select_best_instruction(current, counts) == "r"
  end

  test "select_best_instruction - less ideal" do
    current = "r"
    counts = %{ "r" => 0, "v" => 0, "b" => 1}

    assert select_best_instruction(current, counts) == "b"
  end

  data_test "maximize_program" do
    assert maximize_program(program) == maxxed

    where [
      [:program, :maxxed],

      ["vrvbvg", "rvvvbg"],
      ["groovyyoyo", "rvgyyyoooo"],
      ["roygbvroygbvroygbv", "rrrvvvbbbgggyyyooo"]
    ]
  end

  data_test "maximize_by_sort" do
    assert maximize_by_sort(program) == maxxed

    where [
      [:program, :maxxed],

      ["vrvbvg", "rvvvbg"],
      ["groovyyoyo", "rvgyyyoooo"],
      ["roygbvroygbvroygbv", "rrrvvvbbbgggyyyooo"]
    ]
  end

  data_test "manual rearrangements" do
    # yup, i think i was right. i just sorted these by hand, and sure enough, the heurisitic
    # of just sorting them into the order of "rvbgyo" produces the expected values.

    # and honestly, i'm guessing that's why eric w didn't include the rearrangements
    # for those last two values, because it makes it too obvious
    assert run_program(program) == distance

    where [
      [:program, :distance],
      # vrvbvg
      ["rvvvbg", 33],
      # groovyyoyo
      # rvgyyyoooo
      ["rvgyyyoooo", 55],
      #roygbvroygbvroygbv

      #rrrvvvbbbgggyyyooo
      ["rrrvvvbbbgggyyyooo", 103]
    ]
  end

  # test "Part 2 dumb" do
  #  input = get_file_as_strings("./test/aoc_2026/day02/input.txt") |> hd
  #  assert part_2_dumb(input) == 6463
  # end

  test "Part 2 smart" do
   input = get_file_as_strings("./test/aoc_2026/day02/input.txt") |> hd
   assert part_2_smart(input) == 6463
  end
end
