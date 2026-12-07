import LeanVerify.Correctness
namespace LeanVerify
def ibis_sacred_provenanceInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ibis_sacred_provenanceMint ibis_sacred_provenanceInit 2 (2 * ibis_sacred_provenanceUnitCostWei)).isSome = true := by decide
example : ibis_sacred_provenanceMint { ibis_sacred_provenanceInit with locked := 2 } 1 ibis_sacred_provenanceUnitCostWei = none := by decide
example : ibis_sacred_provenanceAcceptOwner ibis_sacred_provenanceInit 0 = none := by decide
end LeanVerify
