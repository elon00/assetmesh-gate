-- Grounded in assetmesh-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def assetmesh_gateUnitCostWei : Nat := 100000
def assetmesh_gateMaxCap : Nat := 10000
def assetmesh_gateDecimals : Nat := 18
inductive AssetmeshGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
