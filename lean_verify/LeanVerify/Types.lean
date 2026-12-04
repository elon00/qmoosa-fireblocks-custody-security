-- Grounded in qmoosa-fireblocks-custody-security (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def qmoosa_fireblocks_custody_securityUnitCostWei : Nat := 100000
def qmoosa_fireblocks_custody_securityMaxCap : Nat := 10000
def qmoosa_fireblocks_custody_securityDecimals : Nat := 18
inductive QmoosaFireblocksCustodySecurityErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
