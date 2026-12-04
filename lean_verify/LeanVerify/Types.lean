-- Grounded in levelz (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def levelzUnitCostWei : Nat := 1
def levelzMaxCap : Nat := 10000
def levelzDecimals : Nat := 9
inductive LevelzErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
