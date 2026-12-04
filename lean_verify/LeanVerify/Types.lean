-- Grounded in cerc20 (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cerc20UnitCostWei : Nat := 100000
def cerc20MaxCap : Nat := 10000
def cerc20Decimals : Nat := 18
inductive Cerc20Err where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
