-- Grounded in aigate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def aigateUnitCostWei : Nat := 100000
def aigateMaxCap : Nat := 10000
def aigateDecimals : Nat := 18
inductive AigateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
