⟨assert⟩ ← •Import "unittest.bqn"
⟨expected_bake_time, Remaining_time, Preparation_time, Total_time⟩ ← •Import "example_tasks.bqn"

suite ⇐ ⟨
  {
    description ⇐ "Store the expected baking time: the expected baking time"
    task ⇐ 1
    Test ⇐ {𝕊 ·: 40 assert.ShouldEqual expected_bake_time}
  }
  {
    description ⇐ "Calculate the time that is left: after 30 minutes"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 10 assert.ShouldEqual Remaining_time 30}
  }
  {
    description ⇐ "Calculate the time that is left: after 40 minutes"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Remaining_time 40}
  }
  {
    description ⇐ "Calculate the time that is left: after 15 minutes"
    task ⇐ 2
    Test ⇐ {𝕊 ·: 25 assert.ShouldEqual Remaining_time 15}
  }
  {
    description ⇐ "Calculate the preparation time: three layers"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 6 assert.ShouldEqual Preparation_time 3}
  }
  {
    description ⇐ "Calculate the preparation time: one layer"
    task ⇐ 3
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Preparation_time 1}
  }
  {
    description ⇐ "Calculate the total working time: three layers, 20 minutes in the oven"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 26 assert.ShouldEqual 3 Total_time 20}
  }
  {
    description ⇐ "Calculate the total working time: one layer, 30 minutes in the oven"
    task ⇐ 4
    Test ⇐ {𝕊 ·: 32 assert.ShouldEqual 1 Total_time 30}
  }
⟩
