import LeanVerify.Invariants
namespace LeanVerify
theorem panama_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : panama_sovereign_aiExecute st n c sig = none := by
  simp [panama_sovereign_aiExecute, hP]

theorem panama_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    panama_sovereign_aiExecute st n c false = none := by
  simp [panama_sovereign_aiExecute]

theorem panama_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : panama_sovereign_aiExecute st n c sig = none := by
  unfold panama_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
