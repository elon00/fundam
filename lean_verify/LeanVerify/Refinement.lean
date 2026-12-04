import LeanVerify.Correctness
namespace LeanVerify
def fundamInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fundamMint fundamInit 2 (2 * fundamUnitCostWei)).isSome = true := by decide
example : fundamMint { fundamInit with locked := 2 } 1 fundamUnitCostWei = none := by decide
example : fundamAcceptOwner fundamInit 0 = none := by decide
end LeanVerify
