defmodule Aoc2025.Day02Test do
  use ExUnit.Case
  import AocUtils.FileUtils
  import Aoc2025.Day02

  test "find_substring_length throws if given invalid pair" do
    assert_raise RuntimeError, ~r/called/, fn -> find_substring_length({333, 999}) end
  end

  test "find_substring_length returns half the even digit" do
    assert find_substring_length({88888888,99999999}) == 4
    assert find_substring_length({88888888,999999991}) == 4
    assert find_substring_length({8888888,99999999}) == 4
    assert find_substring_length({4444,55555}) == 2
  end

  #test "Part 1" do
  #  input = File.read!("./test/aoc_2025/day02/input.txt")
  #  assert part_1(input) == 0
  #end

  #test "Part 2" do
  #  input = File.read!("./test/aoc_2025/day02/input.txt")
  #  assert part_2(input) == 0
  #end
end
