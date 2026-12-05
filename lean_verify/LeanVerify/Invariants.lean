import LeanVerify.Transitions
namespace LeanVerify
def dewirun_kitSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= dewirun_kitMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
