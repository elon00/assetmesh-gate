import LeanVerify.Invariants
namespace LeanVerify
theorem assetmesh_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : assetmesh_gateMint st amt val = none := by
  simp [assetmesh_gateMint, hLock]

theorem assetmesh_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * assetmesh_gateUnitCostWei) : assetmesh_gateMint st amt val = none := by
  unfold assetmesh_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem assetmesh_gate_zero_owner_rejected (st : ContractState) :
    assetmesh_gateAcceptOwner st 0 = none := by
  simp [assetmesh_gateAcceptOwner]
end LeanVerify
