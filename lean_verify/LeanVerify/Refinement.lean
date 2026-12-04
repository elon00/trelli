import LeanVerify.Correctness
namespace LeanVerify
def trelliInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (trelliMint trelliInit 2 (2 * trelliUnitCostWei)).isSome = true := by decide
example : trelliMint { trelliInit with locked := 2 } 1 trelliUnitCostWei = none := by decide
example : trelliAcceptOwner trelliInit 0 = none := by decide
end LeanVerify
