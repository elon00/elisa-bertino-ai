import LeanVerify.Correctness
namespace LeanVerify
def elisa_bertino_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (elisa_bertino_aiMint elisa_bertino_aiInit 2 (2 * elisa_bertino_aiUnitCostWei)).isSome = true := by decide
example : elisa_bertino_aiMint { elisa_bertino_aiInit with locked := 2 } 1 elisa_bertino_aiUnitCostWei = none := by decide
example : elisa_bertino_aiAcceptOwner elisa_bertino_aiInit 0 = none := by decide
end LeanVerify
