import LeanVerify.Correctness
namespace LeanVerify
def ciphersrch_gateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (ciphersrch_gateMint ciphersrch_gateInit 2 (2 * ciphersrch_gateUnitCostWei)).isSome = true := by decide
example : ciphersrch_gateMint { ciphersrch_gateInit with locked := 2 } 1 ciphersrch_gateUnitCostWei = none := by decide
example : ciphersrch_gateAcceptOwner ciphersrch_gateInit 0 = none := by decide
end LeanVerify
