import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_rwa_t_bills_engine_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_rwa_t_bills_engineMint st amt val = none := by
  simp [qmoosa_rwa_t_bills_engineMint, hLock]

theorem qmoosa_rwa_t_bills_engine_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_rwa_t_bills_engineUnitCostWei) : qmoosa_rwa_t_bills_engineMint st amt val = none := by
  unfold qmoosa_rwa_t_bills_engineMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_rwa_t_bills_engine_zero_owner_rejected (st : ContractState) :
    qmoosa_rwa_t_bills_engineAcceptOwner st 0 = none := by
  simp [qmoosa_rwa_t_bills_engineAcceptOwner]
end LeanVerify
