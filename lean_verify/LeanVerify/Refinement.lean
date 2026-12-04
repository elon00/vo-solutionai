import LeanVerify.Correctness
namespace LeanVerify
def vo_solutionaiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (vo_solutionaiMint vo_solutionaiInit 2 (2 * vo_solutionaiUnitCostWei)).isSome = true := by decide
example : vo_solutionaiMint { vo_solutionaiInit with locked := 2 } 1 vo_solutionaiUnitCostWei = none := by decide
example : vo_solutionaiAcceptOwner vo_solutionaiInit 0 = none := by decide
end LeanVerify
