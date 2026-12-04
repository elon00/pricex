import LeanVerify.Invariants
namespace LeanVerify
theorem pricex_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : pricexMint st amt val = none := by
  simp [pricexMint, hLock]

theorem pricex_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * pricexUnitCostWei) : pricexMint st amt val = none := by
  unfold pricexMint
  simp [Nat.not_le_of_lt hUnder]

theorem pricex_zero_owner_rejected (st : ContractState) :
    pricexAcceptOwner st 0 = none := by
  simp [pricexAcceptOwner]
end LeanVerify
