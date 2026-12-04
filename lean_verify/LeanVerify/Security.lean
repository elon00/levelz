import LeanVerify.Invariants
namespace LeanVerify
theorem levelz_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : levelzMint st amt val = none := by
  simp [levelzMint, hLock]

theorem levelz_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * levelzUnitCostWei) : levelzMint st amt val = none := by
  unfold levelzMint
  simp [Nat.not_le_of_lt hUnder]

theorem levelz_zero_owner_rejected (st : ContractState) :
    levelzAcceptOwner st 0 = none := by
  simp [levelzAcceptOwner]
end LeanVerify
