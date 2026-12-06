import LeanVerify.Transitions
namespace LeanVerify
def rollupgate_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= rollupgate_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
