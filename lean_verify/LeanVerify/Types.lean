-- Grounded in soulx-run (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def soulx_runUnitCostWei : Nat := 100000
def soulx_runMaxCap : Nat := 10000
def soulx_runDecimals : Nat := 18
inductive SoulxRunErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
