import LeanVerify.Correctness
namespace LeanVerify
def temperInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (temperMint temperInit 2 (2 * temperUnitCostWei)).isSome = true := by decide
example : temperMint { temperInit with locked := 2 } 1 temperUnitCostWei = none := by decide
example : temperAcceptOwner temperInit 0 = none := by decide
end LeanVerify
