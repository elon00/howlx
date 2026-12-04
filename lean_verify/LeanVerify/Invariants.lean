import LeanVerify.Transitions
namespace LeanVerify
def howlxSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= howlxMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
