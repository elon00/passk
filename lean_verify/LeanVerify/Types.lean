-- Grounded in passk (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def passkUnitCostWei : Nat := 1
def passkMaxCap : Nat := 10000
def passkDecimals : Nat := 9
inductive PasskErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
