import LeanVerify.Transitions
namespace LeanVerify
def nexusSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nexusMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
