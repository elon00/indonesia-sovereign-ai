import LeanVerify.Correctness
namespace LeanVerify
def indonesia_sovereign_aiInitNode : NodeGuardState := { paused := false, spent := 0, usedNonces := [] }
example : (indonesia_sovereign_aiExecute indonesia_sovereign_aiInitNode 101 5 true).isSome = true := by decide
example : indonesia_sovereign_aiExecute indonesia_sovereign_aiInitNode 101 5 false = none := by decide
example : indonesia_sovereign_aiExecute { indonesia_sovereign_aiInitNode with usedNonces := [101] } 101 5 true = none := by decide
end LeanVerify
