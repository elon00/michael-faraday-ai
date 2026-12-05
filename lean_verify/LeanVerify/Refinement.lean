import LeanVerify.Correctness
namespace LeanVerify
def michael_faraday_aiInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (michael_faraday_aiMint michael_faraday_aiInit 2 (2 * michael_faraday_aiUnitCostWei)).isSome = true := by decide
example : michael_faraday_aiMint { michael_faraday_aiInit with locked := 2 } 1 michael_faraday_aiUnitCostWei = none := by decide
example : michael_faraday_aiAcceptOwner michael_faraday_aiInit 0 = none := by decide
end LeanVerify
