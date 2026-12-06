import LeanVerify.Invariants
namespace LeanVerify
theorem raidenx_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : raidenx_lensMint st amt val = none := by
  simp [raidenx_lensMint, hLock]

theorem raidenx_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * raidenx_lensUnitCostWei) : raidenx_lensMint st amt val = none := by
  unfold raidenx_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem raidenx_lens_zero_owner_rejected (st : ContractState) :
    raidenx_lensAcceptOwner st 0 = none := by
  simp [raidenx_lensAcceptOwner]
end LeanVerify
