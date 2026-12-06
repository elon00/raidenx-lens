-- Grounded in raidenx-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def raidenx_lensUnitCostWei : Nat := 100000
def raidenx_lensMaxCap : Nat := 10000
def raidenx_lensDecimals : Nat := 18
inductive RaidenxLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
