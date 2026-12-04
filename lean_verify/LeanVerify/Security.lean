import LeanVerify.Invariants
namespace LeanVerify
theorem molx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : molxMint st amt val = none := by
  simp [molxMint, hLock]

theorem molx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * molxUnitCostWei) : molxMint st amt val = none := by
  unfold molxMint
  simp [Nat.not_le_of_lt hUnder]

theorem molx_zero_owner_rejected (st : ContractState) :
    molxAcceptOwner st 0 = none := by
  simp [molxAcceptOwner]
end LeanVerify
