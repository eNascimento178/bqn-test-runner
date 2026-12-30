# TODO

- [ ] Build the Docker image and run `./bin/run-in-docker.sh` and `./bin/run-tests-in-docker.sh` again: since `json.bqn` was removed, the tests have only run in WSL.
- [ ] Propose that BQN-unittest exports `Describe`, which gives the status and the message of an outcome. [`bin/run.bqn`](bin/run.bqn) could use it, instead of cutting the message out of the text of `Report`.
- [ ] When the framework changes, copy it here too. Every exercise of the track should have the same version.

## Decisions

### The code of each test

The results need the `test_code` of each test. It is required for concept exercises, whose tests students cannot see.

CBQN cannot show the source of a function: `•Fmt` gives `(function block)` and `•Repr` gives an error. So `run.bqn` reads the test file as text and relies on its layout, which the test generator and `bin/test` of the track check. The other options were:

- the code in the test as a field, such as `code ⇐ "4 assert.ShouldEqual Square 3"`: each test would have its code twice, and the two can differ;
- tests that are strings, run with `•BQN`: the names that they use would have to be passed in, and the test files would be harder to read;
- a parser that understands strings, comments and brackets: it accepts any layout, but a first version made the runner twice as long.

### JSON

The runner used `json.bqn` of bqn-libs, 233 lines, only to write a list of objects with strings. `jq` is needed anyway, and it can also escape the text, so `run.bqn` writes plain text with separators and nothing in BQN handles JSON.
