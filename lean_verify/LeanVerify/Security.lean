import LeanVerify.Invariants
namespace LeanVerify
theorem strikx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : strikxMint st amt val = none := by
  simp [strikxMint, hLock]

theorem strikx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * strikxUnitCostWei) : strikxMint st amt val = none := by
  unfold strikxMint
  simp [Nat.not_le_of_lt hUnder]

theorem strikx_zero_owner_rejected (st : ContractState) :
    strikxAcceptOwner st 0 = none := by
  simp [strikxAcceptOwner]
end LeanVerify
