import LeanVerify.Transitions
namespace LeanVerify
def indonesia_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= indonesia_sovereign_aiQuotaCap
end LeanVerify
