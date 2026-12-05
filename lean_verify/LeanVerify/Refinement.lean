import LeanVerify.Correctness
namespace LeanVerify
def assetmesh_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (assetmesh_gateMint assetmesh_gateInit 2 (2 * assetmesh_gateUnitCostWei)).isSome = true := by decide
example : assetmesh_gateMint { assetmesh_gateInit with locked := 2 } 1 assetmesh_gateUnitCostWei = none := by decide
example : assetmesh_gateAcceptOwner assetmesh_gateInit 0 = none := by decide
end LeanVerify
