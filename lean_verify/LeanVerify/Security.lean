import LeanVerify.Invariants
namespace LeanVerify
theorem amedeo_avogadro_ai_curve_price_nonzero (supply : Nat) :
    amedeo_avogadro_aiCurvePrice supply > 0 := by
  unfold amedeo_avogadro_aiCurvePrice amedeo_avogadro_aiInitialPrice
  omega

theorem amedeo_avogadro_ai_unauthorized_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hAuth : caller != st.authority) : amedeo_avogadro_aiDisburse st caller amt = none := by
  simp [amedeo_avogadro_aiDisburse, hAuth]

theorem amedeo_avogadro_ai_over_reserve_disburse_rejected (st : ReserveState) (caller amt : Nat)
    (hOver : amt > st.reserveLamports) : amedeo_avogadro_aiDisburse st caller amt = none := by
  unfold amedeo_avogadro_aiDisburse
  have hCmp : decide (amt > st.reserveLamports) = true := decide_eq_true hOver
  rw [hCmp]
  simp
end LeanVerify
