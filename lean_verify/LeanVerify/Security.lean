import LeanVerify.Invariants
namespace LeanVerify
theorem aigate_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : aigateMint st amt val = none := by
  simp [aigateMint, hLock]

theorem aigate_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * aigateUnitCostWei) : aigateMint st amt val = none := by
  unfold aigateMint
  simp [Nat.not_le_of_lt hUnder]

theorem aigate_zero_owner_rejected (st : ContractState) :
    aigateAcceptOwner st 0 = none := by
  simp [aigateAcceptOwner]
end LeanVerify
