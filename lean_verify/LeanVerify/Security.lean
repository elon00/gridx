import LeanVerify.Invariants
namespace LeanVerify
theorem gridx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : gridxMint st amt val = none := by
  simp [gridxMint, hLock]

theorem gridx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * gridxUnitCostWei) : gridxMint st amt val = none := by
  unfold gridxMint
  simp [Nat.not_le_of_lt hUnder]

theorem gridx_zero_owner_rejected (st : ContractState) :
    gridxAcceptOwner st 0 = none := by
  simp [gridxAcceptOwner]
end LeanVerify
