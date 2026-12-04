import LeanVerify.Transitions
namespace LeanVerify
def levelzSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= levelzMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
