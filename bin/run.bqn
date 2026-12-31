# Runs the suite of a test file: bqn run.bqn path/to/name_test.bqn path/to/tests.txt
# Both paths have to be absolute. run.sh calls it.
#
# Writes the results as text, and results.jq makes the JSON: a test starts with the character `rs`,
# and `us` is between its fields: name, status, message, task and code.
# Before each test it prints `marker`, so that run.sh can tell which test printed what.

⟨RunSuite⟩ ← •Import "unittest.bqn"
⟨SuiteCode⟩ ← •Import "test_code.bqn"

lf     ← @+10
rs     ← @+30                           # record separator
us     ← @+31                           # unit separator
marker ← rs∾"test"∾rs                   # the same as in results.jq

# Test, its code and its result -> the text for results.jq
Record ← {𝕊 ⟨test,code,description‿status‿message⟩:
  task ← {•Fmt 𝕩.task}⎊"" test
  rs∾1↓∾us⊸∾¨{(¬𝕩∊rs‿us)/𝕩}¨⟨description,status,message,task,code⟩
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
