import LeanVerify.Correctness
namespace LeanVerify
def aigateInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (aigateMint aigateInit 2 (2 * aigateUnitCostWei)).isSome = true := by decide
example : aigateMint { aigateInit with locked := 2 } 1 aigateUnitCostWei = none := by decide
example : aigateAcceptOwner aigateInit 0 = none := by decide
end LeanVerify
