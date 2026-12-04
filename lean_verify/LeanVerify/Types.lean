-- Grounded in pricex (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def pricexUnitCostWei : Nat := 1
def pricexMaxCap : Nat := 10000
def pricexDecimals : Nat := 9
inductive PricexErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
