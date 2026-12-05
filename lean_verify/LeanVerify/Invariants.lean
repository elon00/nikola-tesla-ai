import LeanVerify.Transitions
namespace LeanVerify
def nikola_tesla_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= nikola_tesla_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
