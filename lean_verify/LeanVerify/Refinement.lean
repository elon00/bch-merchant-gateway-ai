import LeanVerify.Correctness
namespace LeanVerify
def bch_merchant_gateway_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (bch_merchant_gateway_aiMint bch_merchant_gateway_aiInit 2 (2 * bch_merchant_gateway_aiUnitCostWei)).isSome = true := by decide
example : bch_merchant_gateway_aiMint { bch_merchant_gateway_aiInit with locked := 2 } 1 bch_merchant_gateway_aiUnitCostWei = none := by decide
example : bch_merchant_gateway_aiAcceptOwner bch_merchant_gateway_aiInit 0 = none := by decide
end LeanVerify
