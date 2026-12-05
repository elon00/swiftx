import LeanVerify.Invariants
namespace LeanVerify
theorem swiftx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : swiftxMint st amt val = none := by
  simp [swiftxMint, hLock]

theorem swiftx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * swiftxUnitCostWei) : swiftxMint st amt val = none := by
  unfold swiftxMint
  simp [Nat.not_le_of_lt hUnder]

theorem swiftx_zero_owner_rejected (st : ContractState) :
    swiftxAcceptOwner st 0 = none := by
  simp [swiftxAcceptOwner]
end LeanVerify
