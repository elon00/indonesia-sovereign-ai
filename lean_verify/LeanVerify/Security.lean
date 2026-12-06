import LeanVerify.Invariants
namespace LeanVerify
theorem indonesia_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : indonesia_sovereign_aiExecute st n c sig = none := by
  simp [indonesia_sovereign_aiExecute, hP]

theorem indonesia_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    indonesia_sovereign_aiExecute st n c false = none := by
  simp [indonesia_sovereign_aiExecute]

theorem indonesia_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : indonesia_sovereign_aiExecute st n c sig = none := by
  unfold indonesia_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
