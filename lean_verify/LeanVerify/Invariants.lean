import LeanVerify.Transitions
namespace LeanVerify
def isogenSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= isogenMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
