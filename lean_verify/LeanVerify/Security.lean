import LeanVerify.Invariants
namespace LeanVerify
theorem isogen_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : isogenMint st amt val = none := by
  simp [isogenMint, hLock]

theorem isogen_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * isogenUnitCostWei) : isogenMint st amt val = none := by
  unfold isogenMint
  simp [Nat.not_le_of_lt hUnder]

theorem isogen_zero_owner_rejected (st : ContractState) :
    isogenAcceptOwner st 0 = none := by
  simp [isogenAcceptOwner]
end LeanVerify
