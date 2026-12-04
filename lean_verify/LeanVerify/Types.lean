-- Grounded in swiftx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def swiftxUnitCostWei : Nat := 1
def swiftxMaxCap : Nat := 10000
def swiftxDecimals : Nat := 9
inductive SwiftxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
