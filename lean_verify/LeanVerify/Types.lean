-- Grounded in synanceia-stonefish-trap (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def synanceia_stonefish_trapUnitCostWei : Nat := 100000
def synanceia_stonefish_trapMaxCap : Nat := 10000
def synanceia_stonefish_trapDecimals : Nat := 18
inductive SynanceiaStonefishTrapErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
