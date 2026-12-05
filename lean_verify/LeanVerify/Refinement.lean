import LeanVerify.Correctness
namespace LeanVerify
def crypto_token_bridge_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (crypto_token_bridge_gateMint crypto_token_bridge_gateInit 2 (2 * crypto_token_bridge_gateUnitCostWei)).isSome = true := by decide
example : crypto_token_bridge_gateMint { crypto_token_bridge_gateInit with locked := 2 } 1 crypto_token_bridge_gateUnitCostWei = none := by decide
example : crypto_token_bridge_gateAcceptOwner crypto_token_bridge_gateInit 0 = none := by decide
end LeanVerify
