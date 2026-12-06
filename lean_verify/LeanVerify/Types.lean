-- Grounded in shardx-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def shardx_gateUnitCostWei : Nat := 100000
def shardx_gateMaxCap : Nat := 10000
def shardx_gateDecimals : Nat := 18
inductive ShardxGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
