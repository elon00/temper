import LeanVerify.Invariants
namespace LeanVerify
theorem temper_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : temperMint st amt val = none := by
  simp [temperMint, hLock]

theorem temper_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * temperUnitCostWei) : temperMint st amt val = none := by
  unfold temperMint
  simp [Nat.not_le_of_lt hUnder]

theorem temper_zero_owner_rejected (st : ContractState) :
    temperAcceptOwner st 0 = none := by
  simp [temperAcceptOwner]
end LeanVerify
