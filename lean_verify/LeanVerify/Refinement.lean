import LeanVerify.Correctness
namespace LeanVerify
def soulx_runInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (soulx_runMint soulx_runInit 2 (2 * soulx_runUnitCostWei)).isSome = true := by decide
example : soulx_runMint { soulx_runInit with locked := 2 } 1 soulx_runUnitCostWei = none := by decide
example : soulx_runAcceptOwner soulx_runInit 0 = none := by decide
end LeanVerify
