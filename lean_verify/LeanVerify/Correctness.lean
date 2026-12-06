import LeanVerify.Security
namespace LeanVerify
theorem nikola_tesla_ai_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : nikola_tesla_aiMint st amt val = some st') :
    st'.totalSupply <= nikola_tesla_aiMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold nikola_tesla_aiMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem nikola_tesla_ai_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : nikola_tesla_aiMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold nikola_tesla_aiMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
