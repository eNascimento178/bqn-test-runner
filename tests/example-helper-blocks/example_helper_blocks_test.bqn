⟨assert⟩ ← •Import "unittest.bqn"
⟨Double⟩ ← •Import "example_helper_blocks.bqn"

# A helper whose lines look like a test. Only the lines of the suite are used for test_code
Quadruple ← {
  {
    Double 𝕩
  }⍟2 𝕩
}

suite ⇐ ⟨
  {
    description ⇐ "double a number"
    Test ⇐ {𝕊 ·: 6 assert.ShouldEqual Double 3}
  }
  {
    description ⇐ "double twice with the helper"
    Test ⇐ {𝕊 ·: 12 assert.ShouldEqual Quadruple 3}
  }
⟩

# Nor the lines after it
Same ← {𝕊 x:
  {
    x
  }
}
