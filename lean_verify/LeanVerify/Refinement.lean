import LeanVerify.Correctness
namespace LeanVerify
def fastInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (fastMint fastInit 2 (2 * fastUnitCostWei)).isSome = true := by decide
example : fastMint { fastInit with locked := 2 } 1 fastUnitCostWei = none := by decide
example : fastAcceptOwner fastInit 0 = none := by decide
end LeanVerify
