-- Grounded in nexus (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nexusUnitCostWei : Nat := 100000
def nexusMaxCap : Nat := 10000
def nexusDecimals : Nat := 18
inductive NexusErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
