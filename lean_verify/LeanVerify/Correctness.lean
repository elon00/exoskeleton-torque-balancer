import LeanVerify.Security
namespace LeanVerify
theorem exoskeleton_torque_balancer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : exoskeleton_torque_balancerMint st amt val = some st') :
    st'.totalSupply <= exoskeleton_torque_balancerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold exoskeleton_torque_balancerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem exoskeleton_torque_balancer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : exoskeleton_torque_balancerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold exoskeleton_torque_balancerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
