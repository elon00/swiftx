import LeanVerify.Security
namespace LeanVerify
theorem swiftx_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : swiftxMint st amt val = some st') :
    st'.totalSupply <= swiftxMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold swiftxMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem swiftx_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : swiftxMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold swiftxMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
