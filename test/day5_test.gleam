import day5.{Append, Backspace, Divide, Multiply, Octal, Replace}
import gleam/set

const sample_input = "[9] [*9] [/2] [1->9] [oct] [bksp]"

pub fn parse_testx() -> Nil {
  let ops = day5.parse(sample_input)
  assert ops
    == [
      day5.Append(9),
      day5.Multiply(9),
      day5.Divide(2),
      day5.Replace(1, 9),
      day5.Octal,
      day5.Backspace,
    ]
}

pub fn process_testx() -> Nil {
  let ops = [Append(9), Backspace, Multiply(9)]
  let display = day5.process(ops, [0])
  assert display == [0]

  let ops = [Multiply(9), Append(7), Replace(0, 2)]
  let display = day5.process(ops, [0])

  assert display == [7]
  let ops = [Append(1), Append(2), Append(3), Backspace, Replace(2, 9)]

  let display = day5.process(ops, [0])
  assert display == [1, 9]

  let display = day5.process([Octal], [1, 2, 3])
  assert display == [1, 7, 3]

  let display = day5.process([Append(7), Divide(2)], [0])
  assert display == [3]
}

pub fn all_permutations_testx() -> Nil {
  let perms = day5.all_permutations([1, 2], 1)
  assert perms == [[1], [2]]

  let perms = day5.all_permutations([1, 2], 2)
  assert set.from_list(perms)
    == set.from_list([[1], [2], [1, 1], [1, 2], [2, 1], [2, 2]])

  let perms = day5.all_permutations([1, 2, 3], 2)
  assert set.from_list(perms)
    == set.from_list([
      [1],
      [2],
      [3],
      [1, 1],
      [1, 2],
      [1, 3],
      [2, 1],
      [2, 2],
      [2, 3],
      [3, 1],
      [3, 2],
      [3, 3],
    ])
}

pub fn easy_testx() -> Nil {
  let result = day5.run_easy(sample_input)
  assert result == 4268
}

pub fn hard_test() -> Nil {
  let result = day5.run_hard(sample_input)
  assert result == 35332647
}
