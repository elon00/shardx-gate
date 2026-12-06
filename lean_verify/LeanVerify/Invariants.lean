import LeanVerify.Transitions
namespace LeanVerify
def shardx_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= shardx_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
