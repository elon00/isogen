import LeanVerify.Correctness
namespace LeanVerify
def isogenInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (isogenMint isogenInit 2 (2 * isogenUnitCostWei)).isSome = true := by decide
example : isogenMint { isogenInit with locked := 2 } 1 isogenUnitCostWei = none := by decide
example : isogenAcceptOwner isogenInit 0 = none := by decide
end LeanVerify
