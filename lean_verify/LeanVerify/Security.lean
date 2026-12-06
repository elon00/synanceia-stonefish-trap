import LeanVerify.Invariants
namespace LeanVerify
theorem synanceia_stonefish_trap_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : synanceia_stonefish_trapMint st amt val = none := by
  simp [synanceia_stonefish_trapMint, hLock]

theorem synanceia_stonefish_trap_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * synanceia_stonefish_trapUnitCostWei) : synanceia_stonefish_trapMint st amt val = none := by
  unfold synanceia_stonefish_trapMint
  simp [Nat.not_le_of_lt hUnder]

theorem synanceia_stonefish_trap_zero_owner_rejected (st : ContractState) :
    synanceia_stonefish_trapAcceptOwner st 0 = none := by
  simp [synanceia_stonefish_trapAcceptOwner]
end LeanVerify
