import LeanVerify.Transitions
namespace LeanVerify
def exoskeleton_torque_balancerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= exoskeleton_torque_balancerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
