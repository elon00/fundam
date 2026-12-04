import LeanVerify.Invariants
namespace LeanVerify
theorem fundam_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : fundamMint st amt val = none := by
  simp [fundamMint, hLock]

theorem fundam_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * fundamUnitCostWei) : fundamMint st amt val = none := by
  unfold fundamMint
  simp [Nat.not_le_of_lt hUnder]

theorem fundam_zero_owner_rejected (st : ContractState) :
    fundamAcceptOwner st 0 = none := by
  simp [fundamAcceptOwner]
end LeanVerify
