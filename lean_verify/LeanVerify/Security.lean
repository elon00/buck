import LeanVerify.Invariants
namespace LeanVerify
theorem buck_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : buckMint st amt val = none := by
  simp [buckMint, hLock]

theorem buck_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * buckUnitCostWei) : buckMint st amt val = none := by
  unfold buckMint
  simp [Nat.not_le_of_lt hUnder]

theorem buck_zero_owner_rejected (st : ContractState) :
    buckAcceptOwner st 0 = none := by
  simp [buckAcceptOwner]
end LeanVerify
