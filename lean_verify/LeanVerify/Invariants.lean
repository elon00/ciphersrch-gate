import LeanVerify.Transitions
namespace LeanVerify
def ciphersrch_gateSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= ciphersrch_gateMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
