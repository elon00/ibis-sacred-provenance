import LeanVerify.State
namespace LeanVerify
def ibis_sacred_provenanceMint (st : ContractState) (amount msgValue : Nat) : Option ContractState :=
  if st.locked != 1 then none
  else if amount = 0 then none
  else if msgValue < amount * ibis_sacred_provenanceUnitCostWei then none
  else if st.totalSupply + amount > ibis_sacred_provenanceMaxCap then none
  else some { st with
    totalSupply := st.totalSupply + amount,
    senderBalance := st.senderBalance + amount }

def ibis_sacred_provenanceAcceptOwner (st : ContractState) (caller : Nat) : Option ContractState :=
  if caller = 0 || caller != st.pendingOwner then none
  else some { st with owner := caller, pendingOwner := 0 }
end LeanVerify
