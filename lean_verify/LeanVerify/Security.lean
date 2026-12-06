import LeanVerify.Invariants
namespace LeanVerify
theorem soulx_run_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : soulx_runMint st amt val = none := by
  simp [soulx_runMint, hLock]

theorem soulx_run_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * soulx_runUnitCostWei) : soulx_runMint st amt val = none := by
  unfold soulx_runMint
  simp [Nat.not_le_of_lt hUnder]

theorem soulx_run_zero_owner_rejected (st : ContractState) :
    soulx_runAcceptOwner st 0 = none := by
  simp [soulx_runAcceptOwner]
end LeanVerify
