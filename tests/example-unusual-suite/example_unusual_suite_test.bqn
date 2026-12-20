⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Half⟩ ← •Import "example_unusual_suite.bqn"

# suite ⇐ ⟨ in a comment, and brackets in strings, do not confuse the runner: {
suite ⇐ ⟨
  {
    description ⇐ "a test in several lines, with ⋄ and }"
    Test ⇐ {𝕊 ·:
      half ← Half 4

      2 assert.ShouldEqual half
    }
  }
  {
    description ⇐ "runs even with the ignore flag"
    ignore ⇐ 1
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual Half 4}   # this one fails
  }
  {
    description ⇐ "a string with "" and a \ and '{'"
    brackets ⇐ "}⟩"∾'}'
    Test ⇐ {𝕊 ·: brackets assert.ShouldEqual Half 3}
  }
  {
    description ⇐ "the error is expected"
    Test ⇐ {𝕊 ·: Half assert._shouldFailWith_ "not an ""even"" number" 3}
  }
⟩
