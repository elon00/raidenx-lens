import LeanVerify.Correctness
namespace LeanVerify
def raidenx_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (raidenx_lensMint raidenx_lensInit 2 (2 * raidenx_lensUnitCostWei)).isSome = true := by decide
example : raidenx_lensMint { raidenx_lensInit with locked := 2 } 1 raidenx_lensUnitCostWei = none := by decide
example : raidenx_lensAcceptOwner raidenx_lensInit 0 = none := by decide
end LeanVerify
