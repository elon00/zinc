import LeanVerify.Transitions
namespace LeanVerify
def zincSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= zincMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
