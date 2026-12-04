import LeanVerify.Correctness
namespace LeanVerify
def certxInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (certxMint certxInit 2 (2 * certxUnitCostWei)).isSome = true := by decide
example : certxMint { certxInit with locked := 2 } 1 certxUnitCostWei = none := by decide
example : certxAcceptOwner certxInit 0 = none := by decide
end LeanVerify
