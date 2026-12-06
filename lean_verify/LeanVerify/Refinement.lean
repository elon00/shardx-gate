import LeanVerify.Correctness
namespace LeanVerify
def shardx_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (shardx_gateMint shardx_gateInit 2 (2 * shardx_gateUnitCostWei)).isSome = true := by decide
example : shardx_gateMint { shardx_gateInit with locked := 2 } 1 shardx_gateUnitCostWei = none := by decide
example : shardx_gateAcceptOwner shardx_gateInit 0 = none := by decide
end LeanVerify
