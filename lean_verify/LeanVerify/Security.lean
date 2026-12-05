import LeanVerify.Invariants
namespace LeanVerify
theorem inflatx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : inflatx_gateMint st amt val = none := by
  simp [inflatx_gateMint, hLock]

theorem inflatx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * inflatx_gateUnitCostWei) : inflatx_gateMint st amt val = none := by
  unfold inflatx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem inflatx_gate_zero_owner_rejected (st : ContractState) :
    inflatx_gateAcceptOwner st 0 = none := by
  simp [inflatx_gateAcceptOwner]
end LeanVerify
