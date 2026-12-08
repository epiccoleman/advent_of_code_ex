 defmodule Aoc2025.Day02 do
  require Integer


  def product_id_str_to_tuple(id_str) do
    id_str
    |> String.split("-")
    |> AocUtils.MiscUtils.digitify()
    |> List.to_tuple()

  end

  @doc """
  Parses the input into a list of tuples from the raw file contents.
  """
  def input_to_tuples(input) do
    input
    |> String.split(",")
    |> Enum.map(&product_id_str_to_tuple/1)
  end

  @doc """
  Returns the number of digits in the number
  """
  def digitc(number), do: length(Integer.digits(number))


  @doc """
  given a list of tuples, eliminate ranges
  for which an invalid id is impossible

  the idea here is to see how far we can narrow the set
  """
  def eliminate_possibilities(tuples) do
    tuples
    |> tap(&(IO.puts("Starting length #{length(&1)}")))
    |> Enum.split_with(fn {a, b} ->
      # this one is for removing ranges in which both numbers have
      # an uneven number of digits, because those can't have a (part 1)
      # invalid id, i think anyway. well, actually, it has to be the same number of digits

      not (digitc(a) == digitc(b) and Integer.is_odd(digitc(a)))
    end )
    |> tap(fn {sheep, goats} -> IO.puts("Kept: #{length(sheep)}, Rejected: #{length(goats)}") end)
    |> then(fn {sheep, _goats} -> sheep end)
  end


  @doc """
  For a given range, (at least, for part 1), there's only one possible length
  for a repeating sequence of digits which would be invalid. That length is one half
  the length of whichever digit has an even number of digits, because:
  * A digit with an uneven length cannot be invalid (you can't have a full repetition)
  * The input contains no ranges wide enough to cover more than one possible length. or, more formally:
    - For all ranges {a, b} in both our test and real input, there exist no ranges for which abs(a - b) > 1
    - (this means that, at least, as long as we only care about single full repetitions, we can calculate the length of the substring fairly simply)

  ```
  # This code demonstrates the last bullet above
  input
    |> Day02.input_to_tuples
    |> Enum.map(fn {a,b} -> {Day02.digitc(a), Day02.digitc(b)} end)
    |> Enum.filter(fn {a, b} -> abs(a - b) > 1 end)

  []

  This means that to find the substring length, we can just take one half of the length of whichever digit in {a,b} is even.

  ```
  Let's also hold it as a precondition for this function that at least one of {a,b} must have an even digit count. If they don't, there's no reason to call this.
  """
  def find_substring_length({a,b}) do
    # this is the case where digitc(a)  != digitc(b), and so we have to figure which of them is even.
    cond do
      digitc(a) == digitc(b) and rem(digitc(a), 2) != 0 -> raise("this shouldn't be called with this tuple")
      digitc(a) == digitc(b) -> digitc(a) / 2
      true ->
      if (rem(digitc(a), 2) == 0) do
        digitc(a) / 2
      else
        digitc(b) / 2
      end
    end
  end

  @doc """
  Given a tuple representing a range of ids, finds any invalid IDs within the range (inclusive),
  where an invalid ID is any ID which is made only of some sequence of digits repeated twice.
  """
  def find_invalid_ids(_tuple) do
    # ok so, i think it's something like this
    # we can get the substring length
    # once we have that we could like, bruteforce enumerate all the possible first substrings
    # and then we would have to check ... what the max second substring could be, based on the range?
    :ok
  end

  def part_1(input) do
    input
  end

  def part_2(input) do
    input
  end
end
