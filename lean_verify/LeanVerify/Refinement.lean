import LeanVerify.Correctness
namespace LeanVerify
def nexusInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (nexusMint nexusInit 2 (2 * nexusUnitCostWei)).isSome = true := by decide
example : nexusMint { nexusInit with locked := 2 } 1 nexusUnitCostWei = none := by decide
example : nexusAcceptOwner nexusInit 0 = none := by decide
end LeanVerify
