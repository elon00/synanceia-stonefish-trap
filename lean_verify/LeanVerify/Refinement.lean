import LeanVerify.Correctness
namespace LeanVerify
def synanceia_stonefish_trapInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (synanceia_stonefish_trapMint synanceia_stonefish_trapInit 2 (2 * synanceia_stonefish_trapUnitCostWei)).isSome = true := by decide
example : synanceia_stonefish_trapMint { synanceia_stonefish_trapInit with locked := 2 } 1 synanceia_stonefish_trapUnitCostWei = none := by decide
example : synanceia_stonefish_trapAcceptOwner synanceia_stonefish_trapInit 0 = none := by decide
end LeanVerify
