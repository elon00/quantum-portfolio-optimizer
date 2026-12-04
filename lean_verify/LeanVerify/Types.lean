-- Grounded in quantum-portfolio-optimizer (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/generate_urs_certificate.py)
namespace LeanVerify
def quantum_portfolio_optimizerUnitCostWei : Nat := 100000
def quantum_portfolio_optimizerMaxCap : Nat := 10000
def quantum_portfolio_optimizerDecimals : Nat := 18
inductive QuantumPortfolioOptimizerErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
