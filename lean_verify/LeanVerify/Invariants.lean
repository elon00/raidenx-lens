import LeanVerify.Transitions
namespace LeanVerify
def raidenx_lensSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= raidenx_lensMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
