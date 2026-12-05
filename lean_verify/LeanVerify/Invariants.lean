import LeanVerify.Transitions
namespace LeanVerify
def temperSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= temperMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
