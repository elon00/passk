import LeanVerify.Invariants
namespace LeanVerify
theorem passk_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : passkMint st amt val = none := by
  simp [passkMint, hLock]

theorem passk_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * passkUnitCostWei) : passkMint st amt val = none := by
  unfold passkMint
  simp [Nat.not_le_of_lt hUnder]

theorem passk_zero_owner_rejected (st : ContractState) :
    passkAcceptOwner st 0 = none := by
  simp [passkAcceptOwner]
end LeanVerify
