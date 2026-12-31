# What was printed -> results.json, when the tests could not run
# $output: everything that was printed, and the error
# $solution, $runner: the folders whose paths should not be shown
# $exit_code: how CBQN ended. It is 1 after an error that was not caught, and then CBQN shows the error

def without($text): split($text) | join("");

($output
  | without("\u001etest\u001e\n")
  | without($solution)
  | without($runner)
  | gsub("(?<![^\n])run\\.bqn:[0-9]+:\n[^\n]*\n[^\n]*\n"; "")  # the lines of the runner in the stack
  | rtrimstr("\n")
) as $text
| {
    features: {tests: ["results_per_test", "task_ids"]},
    status: "error",
    message: (
      [$text[:16000]]
      + (if $exit_code == "1" and $text != "" then []
         else ["CBQN ended with exit code \($exit_code) before finishing the tests"] end)
      | map(select(. != "")) | join("\n")
    )
  }
