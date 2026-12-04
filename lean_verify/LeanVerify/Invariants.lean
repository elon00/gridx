import LeanVerify.Transitions
namespace LeanVerify
def gridxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= gridxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
