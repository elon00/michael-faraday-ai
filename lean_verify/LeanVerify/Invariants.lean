import LeanVerify.Transitions
namespace LeanVerify
def michael_faraday_aiSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= michael_faraday_aiMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
