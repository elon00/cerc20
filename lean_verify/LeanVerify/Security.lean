import LeanVerify.Invariants
namespace LeanVerify
theorem cerc20_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cerc20Mint st amt val = none := by
  simp [cerc20Mint, hLock]

theorem cerc20_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cerc20UnitCostWei) : cerc20Mint st amt val = none := by
  unfold cerc20Mint
  simp [Nat.not_le_of_lt hUnder]

theorem cerc20_zero_owner_rejected (st : ContractState) :
    cerc20AcceptOwner st 0 = none := by
  simp [cerc20AcceptOwner]
end LeanVerify
