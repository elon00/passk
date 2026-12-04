import LeanVerify.Transitions
namespace LeanVerify
def passkSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= passkMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
