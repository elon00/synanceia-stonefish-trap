import LeanVerify.Transitions
namespace LeanVerify
def synanceia_stonefish_trapSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= synanceia_stonefish_trapMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
