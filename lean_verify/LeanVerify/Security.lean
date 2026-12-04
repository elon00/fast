import LeanVerify.Invariants
namespace LeanVerify
theorem fast_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fastMint st amt val = none := by
  simp [fastMint, hLock]

theorem fast_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fastUnitCostWei) : fastMint st amt val = none := by
  unfold fastMint
  simp [Nat.not_le_of_lt hUnder]

theorem fast_zero_owner_rejected (st : ContractState) :
    fastAcceptOwner st 0 = none := by
  simp [fastAcceptOwner]
end LeanVerify
