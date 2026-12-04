import LeanVerify.Transitions
namespace LeanVerify
def cerc20SupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= cerc20MaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
