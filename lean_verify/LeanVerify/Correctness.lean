import LeanVerify.Security
namespace LeanVerify
theorem synanceia_stonefish_trap_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : synanceia_stonefish_trapMint st amt val = some st') :
    st'.totalSupply <= synanceia_stonefish_trapMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold synanceia_stonefish_trapMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem synanceia_stonefish_trap_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : synanceia_stonefish_trapMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold synanceia_stonefish_trapMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
