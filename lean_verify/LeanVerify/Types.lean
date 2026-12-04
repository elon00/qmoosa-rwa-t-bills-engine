-- Grounded in qmoosa-rwa-t-bills-engine (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_rwa_t_bills_engineUnitCostWei : Nat := 100000
def qmoosa_rwa_t_bills_engineMaxCap : Nat := 10000
def qmoosa_rwa_t_bills_engineDecimals : Nat := 18
inductive QmoosaRwaTBillsEngineErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
