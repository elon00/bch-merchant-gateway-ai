-- Grounded in bch-merchant-gateway-ai (contracts/BCHPAYProtocol.sol, src/main.rs, scripts/rea_inspector.py, scripts/rsi_engine.py)
namespace LeanVerify
def bch_merchant_gateway_aiUnitCostWei : Nat := 100000
def bch_merchant_gateway_aiMaxCap : Nat := 10000
def bch_merchant_gateway_aiDecimals : Nat := 9
inductive BchMerchantGatewayAiErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
