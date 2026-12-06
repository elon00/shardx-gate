import LeanVerify.Invariants
namespace LeanVerify
theorem shardx_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : shardx_gateMint st amt val = none := by
  simp [shardx_gateMint, hLock]

theorem shardx_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * shardx_gateUnitCostWei) : shardx_gateMint st amt val = none := by
  unfold shardx_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem shardx_gate_zero_owner_rejected (st : ContractState) :
    shardx_gateAcceptOwner st 0 = none := by
  simp [shardx_gateAcceptOwner]
end LeanVerify
