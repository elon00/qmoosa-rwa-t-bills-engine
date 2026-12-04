import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_rwa_t_bills_engineInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_rwa_t_bills_engineMint qmoosa_rwa_t_bills_engineInit 2 (2 * qmoosa_rwa_t_bills_engineUnitCostWei)).isSome = true := by decide
example : qmoosa_rwa_t_bills_engineMint { qmoosa_rwa_t_bills_engineInit with locked := 2 } 1 qmoosa_rwa_t_bills_engineUnitCostWei = none := by decide
example : qmoosa_rwa_t_bills_engineAcceptOwner qmoosa_rwa_t_bills_engineInit 0 = none := by decide
end LeanVerify
