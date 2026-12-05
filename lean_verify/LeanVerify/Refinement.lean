import LeanVerify.Correctness
namespace LeanVerify
def qmoosa_fireblocks_custody_securityInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (qmoosa_fireblocks_custody_securityMint qmoosa_fireblocks_custody_securityInit 2 (2 * qmoosa_fireblocks_custody_securityUnitCostWei)).isSome = true := by decide
example : qmoosa_fireblocks_custody_securityMint { qmoosa_fireblocks_custody_securityInit with locked := 2 } 1 qmoosa_fireblocks_custody_securityUnitCostWei = none := by decide
example : qmoosa_fireblocks_custody_securityAcceptOwner qmoosa_fireblocks_custody_securityInit 0 = none := by decide
end LeanVerify
