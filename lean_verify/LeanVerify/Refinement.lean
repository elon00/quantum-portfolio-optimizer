import LeanVerify.Correctness
namespace LeanVerify
def quantum_portfolio_optimizerInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (quantum_portfolio_optimizerMint quantum_portfolio_optimizerInit 2 (2 * quantum_portfolio_optimizerUnitCostWei)).isSome = true := by decide
example : quantum_portfolio_optimizerMint { quantum_portfolio_optimizerInit with locked := 2 } 1 quantum_portfolio_optimizerUnitCostWei = none := by decide
example : quantum_portfolio_optimizerAcceptOwner quantum_portfolio_optimizerInit 0 = none := by decide
end LeanVerify
