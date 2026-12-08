import LeanVerify.Transitions
namespace LeanVerify
def vo_solutionaiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= vo_solutionaiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
