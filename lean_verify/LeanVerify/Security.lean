import LeanVerify.Invariants
namespace LeanVerify
theorem bch_merchant_gateway_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : bch_merchant_gateway_aiMint st amt val = none := by
  simp [bch_merchant_gateway_aiMint, hLock]

theorem bch_merchant_gateway_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * bch_merchant_gateway_aiUnitCostWei) : bch_merchant_gateway_aiMint st amt val = none := by
  unfold bch_merchant_gateway_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem bch_merchant_gateway_ai_zero_owner_rejected (st : ContractState) :
    bch_merchant_gateway_aiAcceptOwner st 0 = none := by
  simp [bch_merchant_gateway_aiAcceptOwner]
end LeanVerify
