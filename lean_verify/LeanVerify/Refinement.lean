import LeanVerify.Correctness
namespace LeanVerify
def howlxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (howlxMint howlxInit 2 (2 * howlxUnitCostWei)).isSome = true := by decide
example : howlxMint { howlxInit with locked := 2 } 1 howlxUnitCostWei = none := by decide
example : howlxAcceptOwner howlxInit 0 = none := by decide
end LeanVerify
