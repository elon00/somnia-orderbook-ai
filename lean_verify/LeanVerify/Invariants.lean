import LeanVerify.Transitions
namespace LeanVerify
def somnia_orderbook_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= somnia_orderbook_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
