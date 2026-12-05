import LeanVerify.Transitions
namespace LeanVerify
def crypto_token_bridge_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= crypto_token_bridge_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
