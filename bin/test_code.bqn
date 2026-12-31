# The code of each test, for test_code: ⟨SuiteCode⟩ ← •Import "test_code.bqn"
#
# BQN cannot show the source of a function, so the code comes from the text of the test file.
# The layout says where each test is: between a line "  {" and a line "  }",
# inside the suite, which is between a line "suite ⇐ ⟨" and a line "⟩"

SuiteCode ⇐

lf ← @+10

Lines  ← {text ← (𝕩≠@+13)/𝕩 ⋄ (¯1+(text≠lf)×1++`text=lf)⊔text}
Starts ← {𝕨≡(≠𝕨)↑𝕩}
header ← "Test ⇐ {𝕊 ·:"
hidden ← "  {"‿"    description ⇐"‿"    ignore ⇐"‿"    task ⇐"

# Lines of a test -> the same lines, with only the body of Test. With another header they do not change
Body ← {𝕊 lines:
  at   ← ⊑(header⊸Starts¨lines)⊐1
  test ← at↓lines
  before ← at↑lines
  {
    0=≠test                       ? lines ;
    ⟨header,"}"⟩≡⟨⊑test,¯1⊑test⟩ ? before∾2⊸↓¨1↓¯1↓test ;
    (1=≠test)∧'}'=¯1⊑⊑test        ? before∾⋈(1+≠header)↓¯1↓⊑test ;
    lines
  }
}

# Text of a test file -> the code of each test
SuiteCode ← {𝕊 source:
  lines  ← Lines source
  lines ↩ (1+⊑lines⊐<"suite ⇐ ⟨")↓lines  # only the suite, between a line "suite ⇐ ⟨" and a line "⟩"
  lines ↩ (⊑lines⊐<"⟩")↑lines
  number ← +`lines≡¨<"  {"              # of the last test that started before each line, from 1
  inside ← number>+`lines≡¨<"  }"
  Shown  ← {𝕊 line: ¬∨´Starts⟜line¨hidden}
  {1↓∾lf⊸∾¨Body 4⊸↓¨Shown¨⊸/𝕩}¨(¯1+inside×number)⊔lines
}
