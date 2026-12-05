import LeanVerify.Correctness
namespace LeanVerify
def swiftxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (swiftxMint swiftxInit 2 (2 * swiftxUnitCostWei)).isSome = true := by decide
example : swiftxMint { swiftxInit with locked := 2 } 1 swiftxUnitCostWei = none := by decide
example : swiftxAcceptOwner swiftxInit 0 = none := by decide
end LeanVerify
