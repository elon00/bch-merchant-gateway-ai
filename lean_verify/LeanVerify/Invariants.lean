import LeanVerify.Transitions
namespace LeanVerify
def bch_merchant_gateway_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= bch_merchant_gateway_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
