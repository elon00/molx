import LeanVerify.Correctness
namespace LeanVerify
def molxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (molxMint molxInit 2 (2 * molxUnitCostWei)).isSome = true := by decide
example : molxMint { molxInit with locked := 2 } 1 molxUnitCostWei = none := by decide
example : molxAcceptOwner molxInit 0 = none := by decide
end LeanVerify
