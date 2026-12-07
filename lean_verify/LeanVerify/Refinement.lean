import LeanVerify.Correctness
namespace LeanVerify
def exoskeleton_torque_balancerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (exoskeleton_torque_balancerMint exoskeleton_torque_balancerInit 2 (2 * exoskeleton_torque_balancerUnitCostWei)).isSome = true := by decide
example : exoskeleton_torque_balancerMint { exoskeleton_torque_balancerInit with locked := 2 } 1 exoskeleton_torque_balancerUnitCostWei = none := by decide
example : exoskeleton_torque_balancerAcceptOwner exoskeleton_torque_balancerInit 0 = none := by decide
end LeanVerify
