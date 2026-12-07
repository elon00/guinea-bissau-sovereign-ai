import LeanVerify.Transitions
namespace LeanVerify
def guinea_bissau_sovereign_aiWithinQuota (st : NodeGuardState) : Prop :=
  st.spent <= guinea_bissau_sovereign_aiQuotaCap
end LeanVerify
