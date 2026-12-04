-- Grounded in howlx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def howlxUnitCostWei : Nat := 1
def howlxMaxCap : Nat := 10000
def howlxDecimals : Nat := 9
inductive HowlxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
