# The results that run.bqn writes as text -> results.json
# $tests: the results, with \u001e before each test and \u001f between its fields
# $output: everything that was printed, with a marker before the output of each test

def truncated:
  if length > 500
  then .[:440] + "\n\nOutput was truncated. Please limit to 500 chars"
  else . end;

($output | split("\u001etest\u001e\n")[1:] | map(rtrimstr("\n") | truncated)) as $printed
| [$tests | split("\u001e")[1:][] | split("\u001f")]
| to_entries
| map(
    ($printed[.key] // "") as $text
    | .value as [$name, $status, $message, $task, $code]
    | {name: $name, status: $status}
    + (if $message != "" then {message: $message}
       elif $status != "pass" then {message: "The error has no message"} else {} end)
    + (if $task | test("^[0-9]+$") then {task_id: ($task | tonumber)} else {} end)
    + (if $code != "" then {test_code: $code} else {} end)
    + (if $text != "" then {output: $text} else {} end)
  )
| {
    features: {tests: ["results_per_test", "task_ids"]},
    status: (if all(.[]; .status == "pass") then "pass" else "fail" end),
    tests: .
  }
