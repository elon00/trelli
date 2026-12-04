import LeanVerify.Transitions
namespace LeanVerify
def trelliSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= trelliMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
