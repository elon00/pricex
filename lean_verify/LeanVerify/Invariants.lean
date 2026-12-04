import LeanVerify.Transitions
namespace LeanVerify
def pricexSupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= pricexMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
