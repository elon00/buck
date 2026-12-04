import LeanVerify.Correctness
namespace LeanVerify
def buckInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (buckMint buckInit 2 (2 * buckUnitCostWei)).isSome = true := by decide
example : buckMint { buckInit with locked := 2 } 1 buckUnitCostWei = none := by decide
example : buckAcceptOwner buckInit 0 = none := by decide
end LeanVerify
