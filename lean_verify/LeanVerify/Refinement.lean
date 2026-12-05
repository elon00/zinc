import LeanVerify.Correctness
namespace LeanVerify
def zincInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (zincMint zincInit 2 (2 * zincUnitCostWei)).isSome = true := by decide
example : zincMint { zincInit with locked := 2 } 1 zincUnitCostWei = none := by decide
example : zincAcceptOwner zincInit 0 = none := by decide
end LeanVerify
