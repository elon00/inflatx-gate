import LeanVerify.Transitions
namespace LeanVerify
def inflatx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= inflatx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
