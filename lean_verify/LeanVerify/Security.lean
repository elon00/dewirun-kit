import LeanVerify.Invariants
namespace LeanVerify
theorem dewirun_kit_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : dewirun_kitMint st amt val = none := by
  simp [dewirun_kitMint, hLock]

theorem dewirun_kit_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * dewirun_kitUnitCostWei) : dewirun_kitMint st amt val = none := by
  unfold dewirun_kitMint
  simp [Nat.not_le_of_lt hUnder]

theorem dewirun_kit_zero_owner_rejected (st : ContractState) :
    dewirun_kitAcceptOwner st 0 = none := by
  simp [dewirun_kitAcceptOwner]
end LeanVerify
