import LeanVerify.Correctness
namespace LeanVerify
def rollupgate_lensInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (rollupgate_lensMint rollupgate_lensInit 2 (2 * rollupgate_lensUnitCostWei)).isSome = true := by decide
example : rollupgate_lensMint { rollupgate_lensInit with locked := 2 } 1 rollupgate_lensUnitCostWei = none := by decide
example : rollupgate_lensAcceptOwner rollupgate_lensInit 0 = none := by decide
end LeanVerify
