-- Grounded in buck (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def buckUnitCostWei : Nat := 1
def buckMaxCap : Nat := 10000
def buckDecimals : Nat := 9
inductive BuckErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
