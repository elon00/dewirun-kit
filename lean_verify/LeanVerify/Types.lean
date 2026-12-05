-- Grounded in dewirun-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def dewirun_kitUnitCostWei : Nat := 100000
def dewirun_kitMaxCap : Nat := 10000
def dewirun_kitDecimals : Nat := 18
inductive DewirunKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
