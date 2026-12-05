import LeanVerify.Invariants
namespace LeanVerify
theorem zinc_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : zincMint st amt val = none := by
  simp [zincMint, hLock]

theorem zinc_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * zincUnitCostWei) : zincMint st amt val = none := by
  unfold zincMint
  simp [Nat.not_le_of_lt hUnder]

theorem zinc_zero_owner_rejected (st : ContractState) :
    zincAcceptOwner st 0 = none := by
  simp [zincAcceptOwner]
end LeanVerify
