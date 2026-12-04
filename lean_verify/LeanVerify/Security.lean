import LeanVerify.Invariants
namespace LeanVerify
theorem nexus_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nexusMint st amt val = none := by
  simp [nexusMint, hLock]

theorem nexus_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nexusUnitCostWei) : nexusMint st amt val = none := by
  unfold nexusMint
  simp [Nat.not_le_of_lt hUnder]

theorem nexus_zero_owner_rejected (st : ContractState) :
    nexusAcceptOwner st 0 = none := by
  simp [nexusAcceptOwner]
end LeanVerify
