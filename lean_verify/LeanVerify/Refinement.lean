import LeanVerify.Correctness
namespace LeanVerify
def strikxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (strikxMint strikxInit 2 (2 * strikxUnitCostWei)).isSome = true := by decide
example : strikxMint { strikxInit with locked := 2 } 1 strikxUnitCostWei = none := by decide
example : strikxAcceptOwner strikxInit 0 = none := by decide
end LeanVerify
