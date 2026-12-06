-- Grounded in rollupgate-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def rollupgate_lensUnitCostWei : Nat := 100000
def rollupgate_lensMaxCap : Nat := 10000
def rollupgate_lensDecimals : Nat := 18
inductive RollupgateLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
