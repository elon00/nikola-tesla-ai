import LeanVerify.Invariants
namespace LeanVerify
theorem nikola_tesla_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nikola_tesla_aiMint st amt val = none := by
  simp [nikola_tesla_aiMint, hLock]

theorem nikola_tesla_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nikola_tesla_aiUnitCostWei) : nikola_tesla_aiMint st amt val = none := by
  unfold nikola_tesla_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem nikola_tesla_ai_zero_owner_rejected (st : ContractState) :
    nikola_tesla_aiAcceptOwner st 0 = none := by
  simp [nikola_tesla_aiAcceptOwner]
end LeanVerify
