-- Grounded in ibis-sacred-provenance (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ibis_sacred_provenanceUnitCostWei : Nat := 100000
def ibis_sacred_provenanceMaxCap : Nat := 10000
def ibis_sacred_provenanceDecimals : Nat := 18
inductive IbisSacredProvenanceErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
