import LeanVerify.Invariants
namespace LeanVerify
theorem somnia_orderbook_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : somnia_orderbook_aiMint st amt val = none := by
  simp [somnia_orderbook_aiMint, hLock]

theorem somnia_orderbook_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * somnia_orderbook_aiUnitCostWei) : somnia_orderbook_aiMint st amt val = none := by
  unfold somnia_orderbook_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem somnia_orderbook_ai_zero_owner_rejected (st : ContractState) :
    somnia_orderbook_aiAcceptOwner st 0 = none := by
  simp [somnia_orderbook_aiAcceptOwner]
end LeanVerify
