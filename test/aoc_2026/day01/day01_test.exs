defmodule Aoc2026.Day01Test do
  use ExUnit.Case
  import AocUtils.FileUtils
  import Aoc2026.Day01

  test "Part 1" do
   input = get_file_as_strings("./test/aoc_2026/day01/input.txt")
   assert part_1(input) == 689672100
  end

  test "Part 2" do
   input = get_file_as_strings("./test/aoc_2026/day01/input.txt")
   assert part_2(input) == 157068288
  end
end
