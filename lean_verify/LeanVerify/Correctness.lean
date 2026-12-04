import LeanVerify.Security
namespace LeanVerify
theorem cerc20_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : cerc20Mint st amt val = some st') :
    st'.totalSupply <= cerc20MaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold cerc20Mint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem cerc20_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : cerc20Mint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold cerc20Mint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
