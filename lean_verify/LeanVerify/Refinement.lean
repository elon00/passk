import LeanVerify.Correctness
namespace LeanVerify
def passkInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (passkMint passkInit 2 (2 * passkUnitCostWei)).isSome = true := by decide
example : passkMint { passkInit with locked := 2 } 1 passkUnitCostWei = none := by decide
example : passkAcceptOwner passkInit 0 = none := by decide
end LeanVerify
