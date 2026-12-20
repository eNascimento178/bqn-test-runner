⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Leap_year⟩ ← •Import "example_not_implemented.bqn"

suite ⇐ ⟨
  {
    description ⇐ "year not divisible by 4 in common year"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Leap_year 2015}
  }
  {
    description ⇐ "year divisible by 2, not divisible by 4 in common year"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Leap_year 1970}
  }
  {
    description ⇐ "year divisible by 4, not divisible by 100 in leap year"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Leap_year 1996}
  }
  {
    description ⇐ "year divisible by 4 and 5 is still a leap year"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Leap_year 1960}
  }
  {
    description ⇐ "year divisible by 100, not divisible by 400 in common year"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Leap_year 2100}
  }
  {
    description ⇐ "year divisible by 100 but not by 3 is still not a leap year"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Leap_year 1900}
  }
  {
    description ⇐ "year divisible by 400 is leap year"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Leap_year 2000}
  }
  {
    description ⇐ "year divisible by 400 but not by 125 is still a leap year"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Leap_year 2400}
  }
  {
    description ⇐ "year divisible by 200, not divisible by 400 in common year"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Leap_year 1800}
  }
⟩
