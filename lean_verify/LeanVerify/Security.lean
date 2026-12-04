import LeanVerify.Invariants
namespace LeanVerify
theorem quantum_portfolio_optimizer_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : quantum_portfolio_optimizerMint st amt val = none := by
  simp [quantum_portfolio_optimizerMint, hLock]

theorem quantum_portfolio_optimizer_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * quantum_portfolio_optimizerUnitCostWei) : quantum_portfolio_optimizerMint st amt val = none := by
  unfold quantum_portfolio_optimizerMint
  simp [Nat.not_le_of_lt hUnder]

theorem quantum_portfolio_optimizer_zero_owner_rejected (st : ContractState) :
    quantum_portfolio_optimizerAcceptOwner st 0 = none := by
  simp [quantum_portfolio_optimizerAcceptOwner]
end LeanVerify
