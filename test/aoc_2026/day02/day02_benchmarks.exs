program_str = AocUtils.FileUtils.get_file_as_strings("./test/aoc_2026/day02/input.txt") |> hd

#maximize the program - dumb loop version vs "just sort it, dummy"
Benchee.run(%{
  "loop maxxing" => fn -> Aoc2026.Day02.maximize_program(program_str) end,
  "smart maxxing" => fn -> Aoc2026.Day02.maximize_by_sort(program_str) end
})
