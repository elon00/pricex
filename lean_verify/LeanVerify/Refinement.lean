import LeanVerify.Correctness
namespace LeanVerify
def pricexInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (pricexMint pricexInit 2 (2 * pricexUnitCostWei)).isSome = true := by decide
example : pricexMint { pricexInit with locked := 2 } 1 pricexUnitCostWei = none := by decide
example : pricexAcceptOwner pricexInit 0 = none := by decide
end LeanVerify
