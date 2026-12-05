import LeanVerify.Security
namespace LeanVerify
theorem inflatx_gate_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : inflatx_gateMint st amt val = some st') :
    st'.totalSupply <= inflatx_gateMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold inflatx_gateMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem inflatx_gate_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : inflatx_gateMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold inflatx_gateMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
