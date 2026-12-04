-- Grounded in fundam (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fundamUnitCostWei : Nat := 1
def fundamMaxCap : Nat := 10000
def fundamDecimals : Nat := 9
inductive FundamErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
