import LeanVerify.Correctness
namespace LeanVerify
def cerc20Init : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (cerc20Mint cerc20Init 2 (2 * cerc20UnitCostWei)).isSome = true := by decide
example : cerc20Mint { cerc20Init with locked := 2 } 1 cerc20UnitCostWei = none := by decide
example : cerc20AcceptOwner cerc20Init 0 = none := by decide
end LeanVerify
