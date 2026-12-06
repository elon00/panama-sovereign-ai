import LeanVerify.Transitions
namespace LeanVerify
def panama_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= panama_sovereign_aiQuotaCap
end LeanVerify
