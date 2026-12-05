import LeanVerify.Invariants
namespace LeanVerify
theorem f_sherwood_rowland_ai_curve_price_nonzero (supply : Nat) :
    f_sherwood_rowland_aiCurvePrice supply > 0 := by
  unfold f_sherwood_rowland_aiCurvePrice f_sherwood_rowland_aiInitialPrice
  omega

theorem f_sherwood_rowland_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : f_sherwood_rowland_aiDisburse st caller amt = none := by
  simp [f_sherwood_rowland_aiDisburse, hAuth]

theorem f_sherwood_rowland_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : f_sherwood_rowland_aiDisburse st caller amt = none := by
  unfold f_sherwood_rowland_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
