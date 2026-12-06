import LeanVerify.Invariants
namespace LeanVerify
theorem vint_cerf_ai_curve_price_nonzero (supply : Nat) :
    vint_cerf_aiCurvePrice supply > 0 := by
  unfold vint_cerf_aiCurvePrice vint_cerf_aiInitialPrice
  omega

theorem vint_cerf_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : vint_cerf_aiDisburse st caller amt = none := by
  simp [vint_cerf_aiDisburse, hAuth]

theorem vint_cerf_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : vint_cerf_aiDisburse st caller amt = none := by
  unfold vint_cerf_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
