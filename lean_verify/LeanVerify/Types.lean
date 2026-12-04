-- Grounded in gridx (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def gridxUnitCostWei : Nat := 1
def gridxMaxCap : Nat := 10000
def gridxDecimals : Nat := 9
inductive GridxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
