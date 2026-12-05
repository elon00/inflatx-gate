-- Grounded in inflatx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def inflatx_gateUnitCostWei : Nat := 100000
def inflatx_gateMaxCap : Nat := 10000
def inflatx_gateDecimals : Nat := 18
inductive InflatxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
