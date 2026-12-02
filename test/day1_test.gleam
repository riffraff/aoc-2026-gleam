import day1

const sample_input =
  "57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
"

pub fn easy_test() -> Nil {
  let result = day1.run_easy(sample_input)
  assert result == 186_276
}

pub fn hard_test() -> Nil {
  let result = day1.run_hard(sample_input)
  assert result == 193_050
}
