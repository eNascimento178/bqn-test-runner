# Minimal unit tests, in the style of F#. To run them: bqn unittest.bqn name_test.bqn
# To run the ignored tests too: bqn unittest.bqn --all name_test.bqn
#
# A test file exports a list of tests: suite ⇐ ⟨…⟩
# A test is a namespace with the fields
#   description   a string
#   Test          a function that gives an outcome, from one of the checks in assert:
#                 4 assert.ShouldEqual Square 3
#   ignore        optional: 1 to skip the test, 0 to run it. Anything else is an error

⟨assert⟩ ⇐                             # for the test files
⟨RunSuite, Report⟩ ⇐                   # to run the tests from BQN code
⟨RunTest⟩ ⇐                            # for tests/unittest_test.bqn

# ---- Helpers ----

lf       ← @+10
TextRepr ← •Repr⎊•Fmt                   # •Repr gives an error on functions and namespaces
Text     ← {∧´2=•Type¨⥊𝕩 ? ⥊𝕩 ; TextRepr 𝕩} # `!` accepts any value as its message

# A value as •Fmt draws it, below the current line and indented
GridRepr ← {𝕊 value: ∾{𝕩=lf ? lf∾"    " ; ⋈𝕩}¨lf∾•Fmt value}

# ---- Domain ----

# The outcome of a test, made to work like a poor man's DU (Describe refuses anything else)
# | pass         Test ran, and the check was right
# | fail         Test ran, and the check was wrong
# | ignored      Test did not run, because of the ignore flag
# | error        Test did not give an outcome, eg the solution threw an error
pass    ← ⟨"pass"⟩
ignored ← ⟨"ignored"⟩
Fail    ← {expected 𝕊 got: "fail"‿expected‿got}
Error   ← {𝕊 message: "error"‿message}

# Outcome -> status‿message
Describe ← {
  𝕊 ⟨"pass"⟩: "pass"‿"" ;
  𝕊 ⟨"ignored"⟩: "ignored"‿"" ;
  𝕊 "fail"‿expected‿got: expected ∨○(1<=) got ? "fail"‿(∾⟨"expected",GridRepr expected,lf,"  got",GridRepr got⟩) ;
  𝕊 "fail"‿expected‿got: "fail"‿(∾⟨"expected ",TextRepr expected,", got ",TextRepr got⟩) ;
  𝕊 "error"‿message: "error"‿(Text message)
}

# ---- Assert ----

# The checks. Each gives an outcome. The expected value is on the left
assert ← {
  # expected assert.ShouldEqual F x
  ShouldEqual ⇐ {𝕨≡𝕩 ? pass ; 𝕨 Fail 𝕩}

  # expected tolerance assert._shouldEqualWithin F x, for numbers or arrays of numbers
  _shouldEqualWithin ⇐ {
    expected tolerance _𝕣 got:
    Close ← {𝕨≡○≢𝕩 ? ∧´⥊tolerance≥|𝕨-𝕩 ; 0}⎊0     # something that is not a number is not close
    {expected Close got ? pass ; (∾⟨TextRepr expected," ± ",TextRepr tolerance⟩) Fail got}
  }

  # F assert._shouldFailWith_ message x, or w F assert._shouldFailWith_ message x:
  _shouldFailWith_ ⇐ {
    message ← 𝕘
    𝕨 (message Fail 𝔽)⎊{message ShouldEqual •CurrentError 𝕩} 𝕩
  }
}

# ---- Run ----

# Test -> description‿outcome. With 1 as 𝕨, it runs the test even if it has the ignore flag
RunTest ← {
  𝕊 test: 0 𝕊 test ;
  all 𝕊 test:
  Run     ← {𝕊 ·: test.Test @}⎊{𝕊 ·: Error •CurrentError @}
  Valid   ← {Describe 𝕩 ⋄ 𝕩}⎊(Error "Test has to give an outcome, from one of the checks in assert")
  ignore  ← {𝕩.ignore}⎊0 test
  outcome ← {
    ¬∨´ignore⊸≡¨0‿1 ? Error "ignore has to be a boolean value" ;
    ignore>all       ? ignored ;
    Valid Run @
  }
  ⟨{𝕩.description}⎊"no description" test, outcome⟩
}

# List of tests -> results: a list of description‿outcome. With 1 as 𝕨, it runs the ignored tests too
RunSuite ← {
  𝕊 suite: 0 𝕊 suite ;
  all 𝕊 suite:
  "no tests found" ! 0<≠⥊suite
  "a suite has to be a list of tests" ! ∧´6=•Type¨⥊suite     # 6: namespace
  all⊸RunTest¨⥊suite
}

# Results -> text: one line for each test and one for each message, and the totals
Report ← {𝕊 results:
  width   ← 3+⌈´≠∘⊑¨results
  lines   ← {𝕊 description‿outcome:
    status‿message ← Describe outcome
    ∾⟨description,' '∾(width-≠description)⥊'.'," ",status,lf,{0=≠message ? "" ; ∾⟨"  ",message,lf⟩}⟩
  }¨results
  statuses ← {𝕊 description‿outcome: ⊑Describe outcome}¨results
  Count    ← {(•Fmt +´𝕩⊸≡¨statuses)∾" "∾𝕩}
  ∾lines∾⟨Count "pass",", ",Count "fail",", ",Count "error",", ",Count "ignored",lf⟩
}

# ---- Main ----

# bqn unittest.bqn [--all] path. The path is relative to the current directory
# Shows the report and exits, with 1 if a test gives fail or error
Main ← {𝕊 args:
  paths   ← "--all"⊸≢¨⊸/args
  "usage: bqn unittest.bqn [--all] path" ! 1=≠paths
  path    ← ⊑paths
  file    ← •Import {'/'=⊑path ? path ; •wdpath∾"/"∾path}
  "a test file has to export its suite: suite ⇐ ⟨…⟩" ! {𝕩 •ns.Has "suite"}⎊0 file
  all     ← 1<≠args
  results ← all RunSuite file.suite
  •Out Report results
  •Exit ∨´{𝕊 description‿outcome: ∨´(⊑outcome)⊸≡¨"fail"‿"error"}¨results
}

Main⍟(0<≠) •args     # there are no arguments when a test file imports this one
