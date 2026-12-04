import LeanVerify.Transitions
namespace LeanVerify
def molxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= molxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
