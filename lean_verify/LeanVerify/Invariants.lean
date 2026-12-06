import LeanVerify.Transitions
namespace LeanVerify
def elisa_bertino_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= elisa_bertino_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
