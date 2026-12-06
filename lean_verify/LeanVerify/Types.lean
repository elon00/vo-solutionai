-- Grounded in vo-solutionai (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def vo_solutionaiUnitCostWei : Nat := 100000
def vo_solutionaiMaxCap : Nat := 10000
def vo_solutionaiDecimals : Nat := 18
inductive VoSolutionaiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
