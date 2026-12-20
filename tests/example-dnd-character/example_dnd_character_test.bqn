⟨assert⟩ ← •Import "../../unittest.bqn"
⟨Modifier, Ability, Character⟩ ← •Import "example_dnd_character.bqn"

IsScore ← {(3≤𝕩)∧𝕩≤18}
Abilities ← {𝕊 c: ⟨c.strength, c.dexterity, c.constitution, c.intelligence, c.wisdom, c.charisma⟩}

suite ⇐ ⟨
  {
    description ⇐ "ability modifier for score 3 is -4"
    Test ⇐ {𝕊 ·: ¯4 assert.ShouldEqual Modifier 3}
  }
  {
    description ⇐ "ability modifier for score 4 is -3"
    Test ⇐ {𝕊 ·: ¯3 assert.ShouldEqual Modifier 4}
  }
  {
    description ⇐ "ability modifier for score 5 is -3"
    Test ⇐ {𝕊 ·: ¯3 assert.ShouldEqual Modifier 5}
  }
  {
    description ⇐ "ability modifier for score 6 is -2"
    Test ⇐ {𝕊 ·: ¯2 assert.ShouldEqual Modifier 6}
  }
  {
    description ⇐ "ability modifier for score 7 is -2"
    Test ⇐ {𝕊 ·: ¯2 assert.ShouldEqual Modifier 7}
  }
  {
    description ⇐ "ability modifier for score 8 is -1"
    Test ⇐ {𝕊 ·: ¯1 assert.ShouldEqual Modifier 8}
  }
  {
    description ⇐ "ability modifier for score 9 is -1"
    Test ⇐ {𝕊 ·: ¯1 assert.ShouldEqual Modifier 9}
  }
  {
    description ⇐ "ability modifier for score 10 is 0"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Modifier 10}
  }
  {
    description ⇐ "ability modifier for score 11 is 0"
    Test ⇐ {𝕊 ·: 0 assert.ShouldEqual Modifier 11}
  }
  {
    description ⇐ "ability modifier for score 12 is +1"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Modifier 12}
  }
  {
    description ⇐ "ability modifier for score 13 is +1"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual Modifier 13}
  }
  {
    description ⇐ "ability modifier for score 14 is +2"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Modifier 14}
  }
  {
    description ⇐ "ability modifier for score 15 is +2"
    Test ⇐ {𝕊 ·: 2 assert.ShouldEqual Modifier 15}
  }
  {
    description ⇐ "ability modifier for score 16 is +3"
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual Modifier 16}
  }
  {
    description ⇐ "ability modifier for score 17 is +3"
    Test ⇐ {𝕊 ·: 3 assert.ShouldEqual Modifier 17}
  }
  {
    description ⇐ "ability modifier for score 18 is +4"
    Test ⇐ {𝕊 ·: 4 assert.ShouldEqual Modifier 18}
  }
  {
    description ⇐ "random ability is within range"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual IsScore Ability @}
  }
  {
    description ⇐ "random character has valid abilities"
    Test ⇐ {𝕊 ·: 1 assert.ShouldEqual ∧´IsScore Abilities Character @}
  }
  {
    description ⇐ "random character has valid hitpoints"
    Test ⇐ {𝕊 ·:
      character ← Character @
      (10+Modifier character.constitution) assert.ShouldEqual character.hitpoints
    }
  }
  {
    description ⇐ "each ability is only calculated once"
    Test ⇐ {𝕊 ·:
      character ← Character @
      (Abilities character) assert.ShouldEqual Abilities character
    }
  }
⟩
