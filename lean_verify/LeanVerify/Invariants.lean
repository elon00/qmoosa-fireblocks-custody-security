import LeanVerify.Transitions
namespace LeanVerify
def qmoosa_fireblocks_custody_securitySupplySafe (st : ContractState) : Prop :=
  st.totalSupply <= qmoosa_fireblocks_custody_securityMaxCap ∧ st.senderBalance <= st.totalSupply
end LeanVerify
