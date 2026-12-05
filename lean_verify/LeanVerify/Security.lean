import LeanVerify.Invariants
namespace LeanVerify
theorem elisa_bertino_ai_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : elisa_bertino_aiMint st amt val = none := by
  simp [elisa_bertino_aiMint, hLock]

theorem elisa_bertino_ai_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * elisa_bertino_aiUnitCostWei) : elisa_bertino_aiMint st amt val = none := by
  unfold elisa_bertino_aiMint
  simp [Nat.not_le_of_lt hUnder]

theorem elisa_bertino_ai_zero_owner_rejected (st : ContractState) :
    elisa_bertino_aiAcceptOwner st 0 = none := by
  simp [elisa_bertino_aiAcceptOwner]
end LeanVerify
