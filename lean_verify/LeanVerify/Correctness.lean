import LeanVerify.Security
namespace LeanVerify
theorem ibis_sacred_provenance_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : ibis_sacred_provenanceMint st amt val = some st') :
    st'.totalSupply <= ibis_sacred_provenanceMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold ibis_sacred_provenanceMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem ibis_sacred_provenance_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : ibis_sacred_provenanceMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold ibis_sacred_provenanceMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
