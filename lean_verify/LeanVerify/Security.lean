import LeanVerify.Invariants
namespace LeanVerify
theorem trelli_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : trelliMint st amt val = none := by
  simp [trelliMint, hLock]

theorem trelli_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * trelliUnitCostWei) : trelliMint st amt val = none := by
  unfold trelliMint
  simp [Nat.not_le_of_lt hUnder]

theorem trelli_zero_owner_rejected (st : ContractState) :
    trelliAcceptOwner st 0 = none := by
  simp [trelliAcceptOwner]
end LeanVerify
