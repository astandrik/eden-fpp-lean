import Q7LagBound
import Q7LagWide
import Q7GainLow
import Q7LagTape00
import Q7LagTape55

/-! The concrete 55-step lag estimate used in the total payment bound. -/
noncomputable section
namespace EdenQuad.Propagate
open Paid Cash Gain Cert
set_option autoImplicit false
set_option maxHeartbeats 38000000
set_option maxRecDepth 70000
set_option exponentiation.threshold 750000

theorem first_band : ∀ (i : Fin 7) (r : Fin 4),
    val a00 ((i.val:ℤ)+6,r) = cutAmt ((i.val:ℤ)+6) * 10^48 := by
  decide +kernel

theorem last_band : ∀ (r : Fin 4) (i : Fin 560), slot a55 i.val r ≤ 10^36 := by
  intro r
  fin_cases r <;> decide +kernel

theorem first_val (x : ℤ) (r : Fin 4) :
    val a00 (x,r) = cutAmt x * 10^48 := by
  by_cases h : 6 ≤ x ∧ x ≤ 12
  · let i : Fin 7 := ⟨(x-6).toNat,by omega⟩
    have p : (i.val:ℤ)+6=x := by dsimp [i];omega
    simpa only [p] using first_band i r
  rw [(safe_value safe00 (x,r)).2 (by simp only [radius];omega)]
  unfold cutAmt
  split_ifs <;> omega

theorem last_residual (h : ℤ) (v : Atm) :
    residual a55 h v ≤ 1/10^24 := by
  rcases v with _|⟨x,r⟩
  · norm_num [residual]
  have e : val a55 (x-h,r) ≤ 10^36 := by
    unfold val
    split
    · exact last_band r ⟨(x-h+32).toNat,by omega⟩
    · norm_num
  rw [residual]
  exact le_trans (div_le_div_of_nonneg_right
    (show (val a55 (x-h,r) : ℝ) ≤ 10^36 by exact_mod_cast e) mpos.le) (by norm_num [money])

theorem first_residual (i : Row) (v : Atm) :
    residual a00 i.h v = adjustment i v := by
  rcases v with _|⟨x,r⟩
  · rfl
  rw [residual,first_val,adjustment,deduction,Int.cast_mul,money]
  push_cast
  ring

theorem law_of (table : ℕ → Tape)
    (start : table 0 = a00) (last : table 55 = a55)
    (stages : ∀ t, t < 55 → Step t (table t) (table (t+1))) : Wallet.LagLaw G charge corr rho weight
    (fun t ↦ residual (table t)) near where
  pos := charge_nonneg
  rho := small.1
  unit := weight_bounds
  blank := fun _ _ ↦ rfl
  final := by rw [last];exact last_residual
  empty := by intro i b; simp [corr,height]
  init := by
    intro i a b
    rw [start]
    rw [first_residual]
    cases a <;> rfl
  high := high_prefix
  first := first
  move := step_move
  stop := fun t h ↦ stop (stages t h).first
  step := fun t h ↦ advance h (stages t h)

end EdenQuad.Propagate
#print axioms EdenQuad.Propagate.first_residual
#print axioms EdenQuad.Propagate.last_residual
#print axioms EdenQuad.Propagate.law_of
