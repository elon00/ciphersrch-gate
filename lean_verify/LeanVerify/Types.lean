-- Grounded in ciphersrch-gate (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ciphersrch_gateUnitCostWei : Nat := 100000
def ciphersrch_gateMaxCap : Nat := 10000
def ciphersrch_gateDecimals : Nat := 18
inductive CiphersrchGateErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
