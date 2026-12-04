import LeanVerify.Transitions
namespace LeanVerify
def strikxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= strikxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
