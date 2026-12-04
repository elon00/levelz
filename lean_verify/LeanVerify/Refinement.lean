import LeanVerify.Correctness
namespace LeanVerify
def levelzInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (levelzMint levelzInit 2 (2 * levelzUnitCostWei)).isSome = true := by decide
example : levelzMint { levelzInit with locked := 2 } 1 levelzUnitCostWei = none := by decide
example : levelzAcceptOwner levelzInit 0 = none := by decide
end LeanVerify
