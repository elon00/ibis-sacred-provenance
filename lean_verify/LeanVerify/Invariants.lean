import LeanVerify.Transitions
namespace LeanVerify
def ibis_sacred_provenanceSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ibis_sacred_provenanceMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
