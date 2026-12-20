# Runs the suite of a test file: bqn run.bqn path/to/name_test.bqn path/to/tests.json
# Both paths have to be absolute. run.sh calls it.
#
# Writes a JSON list with the name, status, message and test_code of each test.
# Before each test it prints `marker`, so that run.sh can tell which test printed what.

⟨RunSuite, Report⟩ ← •Import "unittest.bqn"
json ← •Import "json.bqn"

lf     ← @+10
marker ← (@+30)∾"test"∾(@+30)           # the same as in results.jq

# ---- Code of the tests ----

# BQN cannot show the source of a function, so the code comes from the text of the test file.
# The layout says where each test is: between a line "  {" and a line "  }"

Lines ← {text ← (𝕩≠@+13)/𝕩 ⋄ (¯1+(text≠lf)×1++`text=lf)⊔text}

# Text of a test file -> the code of each test, without its description and its ignore flag
SuiteCode ← {𝕊 source:
  lines  ← Lines source
  opens  ← lines≡¨<"  {"
  closes ← lines≡¨<"  }"
  inside ← (¬opens)∧(+`opens)>+`closes
  Shown  ← {𝕊 line: ¬∨´{𝕩≡(≠𝕩)↑line}¨"    description ⇐"‿"    ignore ⇐"}
  {1↓∾lf⊸∾¨4⊸↓¨Shown¨⊸/𝕩}¨(¯1+inside×+`opens)⊔lines
}

# ---- Run ----

# Description‿outcome -> the fields of the test, as the keys≍values that json.bqn takes for an object.
# The message is the one in the report of the framework
Fields ← {code 𝕊 description‿outcome:
  lines   ← Report ⋈""‿outcome          # "... status", the message with 2 spaces before it, the totals
  ends    ← /lines=lf
  message ← (3+⊑ends)↓(¯2⊑¯1‿¯1∾ends)↑lines
  values  ← ⟨description, ⊑outcome, message, code⟩
  (0<≠¨values)⊸/˘"name"‿"status"‿"message"‿"test_code"≍values
}

path‿target ← •args
file ← •Import path
"a test file has to export its suite: suite ⇐ ⟨…⟩" ! {𝕩 •ns.Has "suite"}⎊0 file
suite ← ⥊file.suite
"no tests found" ! 0<≠suite

results ← {•Out marker ⋄ ⊑1 RunSuite ⋈𝕩}¨suite # with 1, it runs the ignored tests too
# If the layout is another one, the tests run without test_code
codes ← {𝕩≠○≠suite ? ""¨suite ; 𝕩} SuiteCode⎊⟨⟩ •file.Chars path
target •file.Chars json.Export codes Fields¨results
