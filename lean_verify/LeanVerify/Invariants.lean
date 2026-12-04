import LeanVerify.Transitions
namespace LeanVerify
def certxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= certxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
