import LowerResult
import Cascade

/-! The tail controls are those of the accepted c=1.3728496 replay
in runs/lower-scalar.log, lines 337–369. -/
noncomputable section
namespace EdenLower

def lastGap (k : ℕ) := if k < 2 then cut k else cut k + 10

def scaledTail : ℕ → ℝ
  | 0 => 1003096008
  | 1 => -1600019319
  | 2 => -841798329
  | 3 => -686813830
  | _ => -5142185

/-- This is the upward-rounded ceiling to include in a *saturated*
residual cell. It is not necessarily the actual maximum of that cell. -/
def threshold : ℕ → ℝ
  | 0 => 24465757
  | 1 => 3233656
  | 2 => -20426499
  | 3 => -16665997
  | _ => -124780

set_option maxHeartbeats 1200000 in
theorem ceilings_checked (k : ℕ) (hk : k < 5) :
    let t := scaledTail k / 41 + 2*q^(lastGap k) * max 0 (-minimum k) * q/(1-q)
    threshold k - 1 < t ∧ t ≤ threshold k := by
  interval_cases k <;> norm_num [lastGap,cut,threshold,scaledTail,minimum,q]

theorem cleared_final :
    (-5142185:ℤ)*100^13+2*211336*59^14 = -511600729062624591451894339882608 := by
  norm_num

/-- A positive tail at the second level and the large negative final
margin are required simultaneously. -/
theorem signed_controls :
    0 < threshold 1 ∧ threshold 4 ≤ 0 ∧ max (-529:ℤ) (-2241) < 0 := by
  norm_num [threshold]

def majorant (k : ℕ) (C : ℝ) (j : ℕ) : ℝ :=
  q^j*C + (1-q^j)*(scaledTail k/41) -
    2*(j:ℝ)*q^(lastGap k)*q^j*minimum k

theorem majorant_succ (k : ℕ) (C : ℝ) (j : ℕ) :
    majorant k C (j+1) = q*majorant k C j + (1-q)*(scaledTail k/41) -
      2*q^(lastGap k+j+1)*minimum k := by
  simp only [majorant,Nat.cast_succ,pow_succ,pow_add]
  ring

theorem majorant_bound (k : ℕ) (hk : k < 5) (C : ℝ)
    (tail : threshold k ≤ C) (j : ℕ) : majorant k C j ≤ C := by
  have hq : 0 ≤ q := by norm_num [q]
  have lt : q < 1 := by norm_num [q]
  have mm : -minimum k ≤ max 0 (-minimum k) := le_max_right ..
  have nonneg : 0 ≤ max 0 (-minimum k) := le_max_left ..
  have input := (ceilings_checked k hk).2.trans tail
  have endtest :
      (1-q)*(scaledTail k/41) + 2*q^(lastGap k)*max 0 (-minimum k)*q ≤ (1-q)*C := by
    have val := (div_le_iff₀ (sub_pos.mpr lt)).mp
      (show 2*q^(lastGap k)*max 0 (-minimum k)*q/(1-q) ≤ C-scaledTail k/41 by
        linarith only [input])
    linarith only [val]
  exact EdenCascade.tail_ceiling q (q^(lastGap k)) (max 0 (-minimum k))
    (minimum k) C (scaledTail k/41) C j hq lt (pow_nonneg hq _) nonneg
    (by linarith only [mm]) le_rfl endtest

/-- Beyond saturation move the higher exterior row down by one.
Its coarse address stays fixed. The abstract input allows the previous
cap to be smaller as well. -/
theorem all_gaps {X : Type} (k : ℕ) (hk : k < 5)
    (gap : X → ℕ) (value cap : X → ℝ)
    (finite : ∀ x, gap x ≤ lastGap k → value x ≤ cap x)
    (tail : ∀ x, lastGap k < gap x → threshold k ≤ cap x)
    (previous : ∀ x, lastGap k < gap x → ∃ y,
      gap y + 1 = gap x ∧ cap y ≤ cap x ∧
      value x ≤ q * value y + (1-q)*(scaledTail k/41) - 2*q^(gap x)*minimum k)
    (x : X) : value x ≤ cap x := by
  have aux (j : ℕ) (y : X) (hy : gap y = lastGap k + j) (c : cap y ≤ cap x) :
      value y ≤ majorant k (cap x) j := by
    induction j generalizing y with
    | zero =>
      simpa [majorant] using (finite y (by omega)).trans c
    | succ j ih =>
      obtain ⟨z,hz,hc,step⟩ := previous y (by omega)
      have pred := ih z (by omega) (hc.trans c)
      rw [majorant_succ]
      have p := mul_le_mul_of_nonneg_left pred (by norm_num [q] : 0 ≤ q)
      rw [hy,← Nat.add_assoc] at step
      linarith only [step,p]
  rcases le_or_gt (gap x) (lastGap k) with h|h
  · exact finite x h
  · exact (aux (gap x-lastGap k) x (by omega) le_rfl).trans
      (majorant_bound k hk (cap x) (tail x h) _)

end EdenLower
end
