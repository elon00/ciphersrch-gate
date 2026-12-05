import LeanVerify.Invariants
namespace LeanVerify
theorem ciphersrch_gate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ciphersrch_gateMint st amt val = none := by
  simp [ciphersrch_gateMint, hLock]

theorem ciphersrch_gate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ciphersrch_gateUnitCostWei) : ciphersrch_gateMint st amt val = none := by
  unfold ciphersrch_gateMint
  simp [Nat.not_le_of_lt hUnder]

theorem ciphersrch_gate_zero_owner_rejected (st : ContractState) :
    ciphersrch_gateAcceptOwner st 0 = none := by
  simp [ciphersrch_gateAcceptOwner]
end LeanVerify
