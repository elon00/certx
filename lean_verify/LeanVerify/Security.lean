import LeanVerify.Invariants
namespace LeanVerify
theorem certx_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : certxMint st amt val = none := by
  simp [certxMint, hLock]

theorem certx_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * certxUnitCostWei) : certxMint st amt val = none := by
  unfold certxMint
  simp [Nat.not_le_of_lt hUnder]

theorem certx_zero_owner_rejected (st : ContractState) :
    certxAcceptOwner st 0 = none := by
  simp [certxAcceptOwner]
end LeanVerify
