import LeanVerify.Invariants
namespace LeanVerify
theorem qmoosa_fireblocks_custody_security_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : qmoosa_fireblocks_custody_securityMint st amt val = none := by
  simp [qmoosa_fireblocks_custody_securityMint, hLock]

theorem qmoosa_fireblocks_custody_security_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * qmoosa_fireblocks_custody_securityUnitCostWei) : qmoosa_fireblocks_custody_securityMint st amt val = none := by
  unfold qmoosa_fireblocks_custody_securityMint
  simp [Nat.not_le_of_lt hUnder]

theorem qmoosa_fireblocks_custody_security_zero_owner_rejected (st : ContractState) :
    qmoosa_fireblocks_custody_securityAcceptOwner st 0 = none := by
  simp [qmoosa_fireblocks_custody_securityAcceptOwner]
end LeanVerify
