import LeanVerify.Correctness
namespace LeanVerify
def nikola_tesla_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nikola_tesla_aiMint nikola_tesla_aiInit 2 (2 * nikola_tesla_aiUnitCostWei)).isSome = true := by decide
example : nikola_tesla_aiMint { nikola_tesla_aiInit with locked := 2 } 1 nikola_tesla_aiUnitCostWei = none := by decide
example : nikola_tesla_aiAcceptOwner nikola_tesla_aiInit 0 = none := by decide
end LeanVerify
