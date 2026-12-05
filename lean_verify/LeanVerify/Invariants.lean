import LeanVerify.Transitions
namespace LeanVerify
def aigateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= aigateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
