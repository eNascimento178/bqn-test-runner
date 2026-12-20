Modifier ⇐ {⌊2÷˜𝕩-10}

# The sum of the three highest of four dice
Ability ⇐ {𝕊 ·: +´1↓∧1+4•rand.Range 6}

Character ⇐ {𝕊 ·:
  strength     ⇐ Ability @
  dexterity    ⇐ Ability @
  constitution ⇐ Ability @
  intelligence ⇐ Ability @
  wisdom       ⇐ Ability @
  charisma     ⇐ Ability @
  hitpoints    ⇐ 10+Modifier constitution
}
