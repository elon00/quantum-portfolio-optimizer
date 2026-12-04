import LeanVerify.Transitions
namespace LeanVerify
def quantum_portfolio_optimizerSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= quantum_portfolio_optimizerMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
