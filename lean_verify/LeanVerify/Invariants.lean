import LeanVerify.Transitions
namespace LeanVerify
def buckSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= buckMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
