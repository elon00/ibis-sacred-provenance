import LeanVerify.Invariants
namespace LeanVerify
theorem ibis_sacred_provenance_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ibis_sacred_provenanceMint st amt val = none := by
  simp [ibis_sacred_provenanceMint, hLock]

theorem ibis_sacred_provenance_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ibis_sacred_provenanceUnitCostWei) : ibis_sacred_provenanceMint st amt val = none := by
  unfold ibis_sacred_provenanceMint
  simp [Nat.not_le_of_lt hUnder]

theorem ibis_sacred_provenance_zero_owner_rejected (st : ContractState) :
    ibis_sacred_provenanceAcceptOwner st 0 = none := by
  simp [ibis_sacred_provenanceAcceptOwner]
end LeanVerify
