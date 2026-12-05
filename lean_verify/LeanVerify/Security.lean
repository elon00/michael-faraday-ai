import LeanVerify.Invariants
namespace LeanVerify
theorem michael_faraday_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : michael_faraday_aiMint st amt val = none := by
  simp [michael_faraday_aiMint, hLock]

theorem michael_faraday_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * michael_faraday_aiUnitCostWei) : michael_faraday_aiMint st amt val = none := by
  unfold michael_faraday_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem michael_faraday_ai_zero_owner_rejected (st : ContractState) :
    michael_faraday_aiAcceptOwner st 0 = none := by
  simp [michael_faraday_aiAcceptOwner]
end LeanVerify
