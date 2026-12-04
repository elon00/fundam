import LeanVerify.Transitions
namespace LeanVerify
def fundamSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fundamMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
