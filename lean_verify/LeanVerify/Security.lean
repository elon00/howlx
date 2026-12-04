import LeanVerify.Invariants
namespace LeanVerify
theorem howlx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : howlxMint st amt val = none := by
  simp [howlxMint, hLock]

theorem howlx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * howlxUnitCostWei) : howlxMint st amt val = none := by
  unfold howlxMint
  simp [Nat.not_le_of_lt hUnder]

theorem howlx_zero_owner_rejected (st : ContractState) :
    howlxAcceptOwner st 0 = none := by
  simp [howlxAcceptOwner]
end LeanVerify
