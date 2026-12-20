# TODO

## Find a better way to get the code of each test

The results need the `test_code` of each test. It is required for concept exercises, whose tests students cannot see, and recommended for practice exercises.

CBQN cannot show the source of a function: `•Fmt` gives `(function block)` and `•Repr` gives an error. So [`bin/run.bqn`](bin/run.bqn) reads the test file as text and relies on its layout: each test is between a line `  {` and a line `  }`, with exactly two spaces before the bracket. With another layout the tests still run, but without `test_code`.

This works, but the layout is a rule that nothing in BQN enforces. Options to weigh:

- [ ] Keep the layout rule, and have the track's test generator and `--check` guarantee it.
- [ ] Put the code in the test as a field, such as `code ⇐ "4 assert.ShouldEqual Square 3"`, written by the test generator. The runner stays simple, but each test has its code twice.
- [ ] Make the framework able to give the code of a test, eg tests that are strings run with `•BQN` or `•ReBQN`. The names the test uses, such as the solution's functions, would have to be passed in.
- [ ] Write a parser that understands strings, characters, comments and brackets. It accepts any layout, but a first version made the runner twice as long.

## Link tests to tasks (`task_id`)

Version 3 of the [test runner interface](https://github.com/exercism/docs/blob/main/building/tooling/test-runners/interface.md) adds a `task_id` to each test, the number of the task in the exercise's `instructions.md`. Only concept exercises have tasks for now, and the track has none yet, so the runner writes version 2.

- [ ] Choose how a test names its task, eg a field `task ⇐ 1` in the test. The framework ignores fields it does not know, so this needs no change there, unless `Report` should show it too.
- [ ] Write `task_id` in the results when a test has a task, and change the version to 3.
- [ ] Add an example with tasks to `tests/`.
