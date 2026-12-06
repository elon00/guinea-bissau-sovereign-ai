import LeanVerify.Invariants
namespace LeanVerify
theorem guinea_bissau_sovereign_ai_paused_fail_closed (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hP : st.paused = true) : guinea_bissau_sovereign_aiExecute st n c sig = none := by
  simp [guinea_bissau_sovereign_aiExecute, hP]

theorem guinea_bissau_sovereign_ai_bad_sig_fail_closed (st : NodeGuardState) (n c : Nat) :
    guinea_bissau_sovereign_aiExecute st n c false = none := by
  simp [guinea_bissau_sovereign_aiExecute]

theorem guinea_bissau_sovereign_ai_replay_rejected (st : NodeGuardState) (n c : Nat) (sig : Bool)
    (hSeen : st.usedNonces.contains n = true) : guinea_bissau_sovereign_aiExecute st n c sig = none := by
  unfold guinea_bissau_sovereign_aiExecute
  rw [hSeen]
  simp
end LeanVerify
