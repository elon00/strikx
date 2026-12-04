-- Grounded in strikx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def strikxUnitCostWei : Nat := 1
def strikxMaxCap : Nat := 10000
def strikxDecimals : Nat := 9
inductive StrikxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
