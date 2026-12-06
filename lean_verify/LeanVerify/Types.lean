-- Grounded in exoskeleton-torque-balancer (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def exoskeleton_torque_balancerUnitCostWei : Nat := 100000
def exoskeleton_torque_balancerMaxCap : Nat := 10000
def exoskeleton_torque_balancerDecimals : Nat := 18
inductive ExoskeletonTorqueBalancerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
