# Runs the suite of a test file: bqn run.bqn path/to/name_test.bqn path/to/tests.txt
# Both paths have to be absolute. run.sh calls it.
#
# Writes the results as text, and results.jq makes the JSON: a test starts with the character `rs`,
# and `us` is between its fields: name, status, message, task and code.
# Before each test it prints `marker`, so that run.sh can tell which test printed what.

⟨RunSuite, Report⟩ ← •Import "unittest.bqn"

lf     ← @+10
rs     ← @+30                           # record separator
us     ← @+31                           # unit separator
marker ← rs∾"test"∾rs                   # the same as in results.jq

# ---- Code of the tests ----

# BQN cannot show the source of a function, so the code comes from the text of the test file.
# The layout says where each test is: between a line "  {" and a line "  }"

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
  number ← +`lines≡¨<"  {"              # of the last test that started before each line, from 1
  inside ← number>+`lines≡¨<"  }"
  Shown  ← {𝕊 line: ¬∨´Starts⟜line¨hidden}
  {1↓∾lf⊸∾¨Body 4⊸↓¨Shown¨⊸/𝕩}¨(¯1+inside×number)⊔lines
}

# ---- Run ----

# Test, its code and its result -> the text for results.jq
# The message is the one in the report of the framework
Record ← {𝕊 ⟨test,code,description‿outcome⟩:
  lines   ← Report ⋈""‿outcome          # "... status", the message with 2 spaces before it, the totals
  ends    ← /lines=lf
  message ← (3+⊑ends)↓(¯2⊑¯1‿¯1∾ends)↑lines
  task    ← {•Fmt 𝕩.task}⎊"" test
  rs∾1↓∾us⊸∾¨{(¬𝕩∊rs‿us)/𝕩}¨⟨description,⊑outcome,message,task,code⟩
}

path‿target ← •args
file ← •Import path
"a test file has to export its suite: suite ⇐ ⟨…⟩" ! {𝕩 •ns.Has "suite"}⎊0 file
suite ← ⥊file.suite
"no tests found" ! 0<≠suite

results ← {•Out marker ⋄ ⊑1 RunSuite ⋈𝕩}¨suite # with 1, it runs the ignored tests too
# If the layout is another one, the tests run without test_code
codes ← {𝕩≠○≠suite ? ""¨suite ; 𝕩} SuiteCode⎊⟨⟩ •file.Chars path
target •file.Chars ∾{𝕊 i: Record ⟨i⊑suite,i⊑codes,i⊑results⟩}¨↕≠suite
