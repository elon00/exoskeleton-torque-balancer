import LeanVerify.Invariants
namespace LeanVerify
theorem exoskeleton_torque_balancer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : exoskeleton_torque_balancerMint st amt val = none := by
  simp [exoskeleton_torque_balancerMint, hLock]

theorem exoskeleton_torque_balancer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * exoskeleton_torque_balancerUnitCostWei) : exoskeleton_torque_balancerMint st amt val = none := by
  unfold exoskeleton_torque_balancerMint
  simp [Nat.not_le_of_lt hUnder]

theorem exoskeleton_torque_balancer_zero_owner_rejected (st : ContractState) :
    exoskeleton_torque_balancerAcceptOwner st 0 = none := by
  simp [exoskeleton_torque_balancerAcceptOwner]
end LeanVerify
