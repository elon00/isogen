-- Grounded in isogen (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def isogenUnitCostWei : Nat := 1
def isogenMaxCap : Nat := 10000
def isogenDecimals : Nat := 9
inductive IsogenErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
