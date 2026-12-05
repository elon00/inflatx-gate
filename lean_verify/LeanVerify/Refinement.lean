import LeanVerify.Correctness
namespace LeanVerify
def inflatx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (inflatx_gateMint inflatx_gateInit 2 (2 * inflatx_gateUnitCostWei)).isSome = true := by decide
example : inflatx_gateMint { inflatx_gateInit with locked := 2 } 1 inflatx_gateUnitCostWei = none := by decide
example : inflatx_gateAcceptOwner inflatx_gateInit 0 = none := by decide
end LeanVerify
