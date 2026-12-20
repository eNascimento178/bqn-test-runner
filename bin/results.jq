# The list of tests that run.bqn writes -> results.json
# $output: everything that was printed, with a marker before the output of each test

def truncated:
  if length > 500
  then .[:440] + "\n\nOutput was truncated. Please limit to 500 chars"
  else . end;

($output | split("\u001etest\u001e\n")[1:]) as $printed
| to_entries
| map(
    ($printed[.key] // "" | rtrimstr("\n") | truncated) as $text
    | .value
    | if .status != "pass" and (.message // "") == "" then .message = "The error has no message" else . end
    | if $text != "" then .output = $text else . end
  )
| {
    version: 2,
    status: (if all(.[]; .status == "pass") then "pass" else "fail" end),
    tests: .
  }
