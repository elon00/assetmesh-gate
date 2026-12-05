import LeanVerify.Transitions
namespace LeanVerify
def assetmesh_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= assetmesh_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
