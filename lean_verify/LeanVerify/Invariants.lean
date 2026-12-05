import LeanVerify.Transitions
namespace LeanVerify
def swiftxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= swiftxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
