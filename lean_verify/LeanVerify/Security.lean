import LeanVerify.Invariants
namespace LeanVerify
theorem rollupgate_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : rollupgate_lensMint st amt val = none := by
  simp [rollupgate_lensMint, hLock]

theorem rollupgate_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * rollupgate_lensUnitCostWei) : rollupgate_lensMint st amt val = none := by
  unfold rollupgate_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem rollupgate_lens_zero_owner_rejected (st : ContractState) :
    rollupgate_lensAcceptOwner st 0 = none := by
  simp [rollupgate_lensAcceptOwner]
end LeanVerify
