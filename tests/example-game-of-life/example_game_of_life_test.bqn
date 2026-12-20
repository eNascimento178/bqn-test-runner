⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Tick⟩ ← •Import "example_game_of_life.bqn"

suite ⇐ ⟨
  {
    description ⇐ "empty matrix"
    cells ⇐ 0‿0⥊0
    expected ⇐ 0‿0⥊0
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Tick cells}
  }
  {
    description ⇐ "live cells with zero live neighbors die"
    cells ⇐ [
      0‿0‿0
      0‿1‿0
      0‿0‿0
    ]
    expected ⇐ [
      0‿0‿0
      0‿0‿0
      0‿0‿0
    ]
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Tick cells}
  }
  {
    description ⇐ "live cells with only one live neighbor die"
    cells ⇐ [
      0‿0‿0
      0‿1‿0
      0‿1‿0
    ]
    expected ⇐ [
      0‿0‿0
      0‿0‿0
      0‿0‿0
    ]
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Tick cells}
  }
  {
    description ⇐ "live cells with two live neighbors stay alive"
    cells ⇐ [
      1‿0‿1
      1‿0‿1
      1‿0‿1
    ]
    expected ⇐ [
      0‿0‿0
      1‿0‿1
      0‿0‿0
    ]
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Tick cells}
  }
  {
    description ⇐ "live cells with three live neighbors stay alive"
    cells ⇐ [
      0‿1‿0
      1‿0‿0
      1‿1‿0
    ]
    expected ⇐ [
      0‿0‿0
      1‿0‿0
      1‿1‿0
    ]
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Tick cells}
  }
  {
    description ⇐ "dead cells with three live neighbors become alive"
    cells ⇐ [
      1‿1‿0
      0‿0‿0
      1‿0‿0
    ]
    expected ⇐ [
      0‿0‿0
      1‿1‿0
      0‿0‿0
    ]
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Tick cells}
  }
  {
    description ⇐ "live cells with four or more neighbors die"
    cells ⇐ [
      1‿1‿1
      1‿1‿1
      1‿1‿1
    ]
    expected ⇐ [
      1‿0‿1
      0‿0‿0
      1‿0‿1
    ]
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Tick cells}
  }
  {
    description ⇐ "bigger matrix"
    cells ⇐ [
      1‿1‿0‿1‿1‿0‿0‿0
      1‿0‿1‿1‿0‿0‿0‿0
      1‿1‿1‿0‿0‿1‿1‿1
      0‿0‿0‿0‿0‿1‿1‿0
      1‿0‿0‿0‿1‿1‿0‿0
      1‿1‿0‿0‿0‿1‿1‿1
      0‿0‿1‿0‿1‿0‿0‿1
      1‿0‿0‿0‿0‿0‿1‿1
    ]
    expected ⇐ [
      1‿1‿0‿1‿1‿0‿0‿0
      0‿0‿0‿0‿0‿1‿1‿0
      1‿0‿1‿1‿1‿1‿0‿1
      1‿0‿0‿0‿0‿0‿0‿1
      1‿1‿0‿0‿1‿0‿0‿1
      1‿1‿0‿1‿0‿0‿0‿1
      1‿0‿0‿0‿0‿0‿0‿0
      0‿0‿0‿0‿0‿0‿1‿1
    ]
    Test ⇐ {𝕊 ·: expected assert.ShouldEqual Tick cells}
  }
⟩
