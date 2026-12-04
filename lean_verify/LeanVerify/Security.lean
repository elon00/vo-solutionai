import LeanVerify.Invariants
namespace LeanVerify
theorem vo_solutionai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : vo_solutionaiMint st amt val = none := by
  simp [vo_solutionaiMint, hLock]

theorem vo_solutionai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * vo_solutionaiUnitCostWei) : vo_solutionaiMint st amt val = none := by
  unfold vo_solutionaiMint
  simp [Nat.not_le_of_lt hUnder]

theorem vo_solutionai_zero_owner_rejected (st : ContractState) :
    vo_solutionaiAcceptOwner st 0 = none := by
  simp [vo_solutionaiAcceptOwner]
end LeanVerify
