import LeanVerify.Correctness
namespace LeanVerify
def dewirun_kitInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (dewirun_kitMint dewirun_kitInit 2 (2 * dewirun_kitUnitCostWei)).isSome = true := by decide
example : dewirun_kitMint { dewirun_kitInit with locked := 2 } 1 dewirun_kitUnitCostWei = none := by decide
example : dewirun_kitAcceptOwner dewirun_kitInit 0 = none := by decide
end LeanVerify
