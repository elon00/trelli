-- Grounded in trelli (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def trelliUnitCostWei : Nat := 1
def trelliMaxCap : Nat := 10000
def trelliDecimals : Nat := 9
inductive TrelliErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
