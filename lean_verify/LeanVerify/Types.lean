-- Grounded in temper (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def temperUnitCostWei : Nat := 1
def temperMaxCap : Nat := 10000
def temperDecimals : Nat := 9
inductive TemperErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
