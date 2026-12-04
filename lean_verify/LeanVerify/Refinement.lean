import LeanVerify.Correctness
namespace LeanVerify
def gridxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (gridxMint gridxInit 2 (2 * gridxUnitCostWei)).isSome = true := by decide
example : gridxMint { gridxInit with locked := 2 } 1 gridxUnitCostWei = none := by decide
example : gridxAcceptOwner gridxInit 0 = none := by decide
end LeanVerify
