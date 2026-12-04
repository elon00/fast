import LeanVerify.Transitions
namespace LeanVerify
def fastSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= fastMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
