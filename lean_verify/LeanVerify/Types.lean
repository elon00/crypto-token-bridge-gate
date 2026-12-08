-- Grounded in crypto-token-bridge-gate (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def crypto_token_bridge_gateUnitCostWei : Nat := 1
def crypto_token_bridge_gateMaxCap : Nat := 10000
def crypto_token_bridge_gateDecimals : Nat := 9
inductive CryptoTokenBridgeGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
