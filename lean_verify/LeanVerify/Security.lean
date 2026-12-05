import LeanVerify.Invariants
namespace LeanVerify
theorem gottfried_leibniz_ai_curve_price_nonzero (supply : Nat) :
    gottfried_leibniz_aiCurvePrice supply > 0 := by
  unfold gottfried_leibniz_aiCurvePrice gottfried_leibniz_aiInitialPrice
  omega

theorem gottfried_leibniz_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : gottfried_leibniz_aiDisburse st caller amt = none := by
  simp [gottfried_leibniz_aiDisburse, hAuth]

theorem gottfried_leibniz_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : gottfried_leibniz_aiDisburse st caller amt = none := by
  unfold gottfried_leibniz_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
