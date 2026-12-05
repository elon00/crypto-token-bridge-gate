import LeanVerify.Invariants
namespace LeanVerify
theorem crypto_token_bridge_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : crypto_token_bridge_gateMint st amt val = none := by
  simp [crypto_token_bridge_gateMint, hLock]

theorem crypto_token_bridge_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * crypto_token_bridge_gateUnitCostWei) : crypto_token_bridge_gateMint st amt val = none := by
  unfold crypto_token_bridge_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem crypto_token_bridge_gate_zero_owner_rejected (st : ContractState) :
    crypto_token_bridge_gateAcceptOwner st 0 = none := by
  simp [crypto_token_bridge_gateAcceptOwner]
end LeanVerify
