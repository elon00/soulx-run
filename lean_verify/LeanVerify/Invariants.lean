import LeanVerify.Transitions
namespace LeanVerify
def soulx_runSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= soulx_runMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
