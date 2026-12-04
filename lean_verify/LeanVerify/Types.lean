-- Grounded in fast (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def fastUnitCostWei : Nat := 1
def fastMaxCap : Nat := 10000
def fastDecimals : Nat := 9
inductive FastErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
