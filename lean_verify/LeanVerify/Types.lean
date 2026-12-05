-- Grounded in zinc (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def zincUnitCostWei : Nat := 1
def zincMaxCap : Nat := 10000
def zincDecimals : Nat := 9
inductive ZincErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
