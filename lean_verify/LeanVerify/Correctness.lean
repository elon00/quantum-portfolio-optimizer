import LeanVerify.Security
namespace LeanVerify
theorem quantum_portfolio_optimizer_mint_preserves_cap (st st' : ContractState) (amt val : Nat)
    (hOk : quantum_portfolio_optimizerMint st amt val = some st') :
    st'.totalSupply <= quantum_portfolio_optimizerMaxCap ∧ st'.totalSupply = st.totalSupply + amt := by
  unfold quantum_portfolio_optimizerMint at hOk
  repeat (split at hOk; try contradiction)
  rename_i hL hA hV hCap
  injection hOk with hEq
  subst hEq
  dsimp only
  omega

theorem quantum_portfolio_optimizer_mint_conserves_supply_diff (st st' : ContractState) (amt val : Nat)
    (hInv : st.senderBalance <= st.totalSupply)
    (hOk : quantum_portfolio_optimizerMint st amt val = some st') :
    st'.senderBalance <= st'.totalSupply := by
  unfold quantum_portfolio_optimizerMint at hOk
  repeat (split at hOk; try contradiction)
  injection hOk with hEq
  subst hEq
  dsimp only
  omega
end LeanVerify
