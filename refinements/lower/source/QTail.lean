import QRate

/-! The finite recurrence is rounded outwards at both signed operations.
The tail beyond saturation is handled over the reals at the original rate. -/
noncomputable section
namespace Quinn
open EdenLower
set_option maxHeartbeats 2400000

def rawTip : ℕ → ℤ
  | 0 => 1003246806
  | 1 => -1599937360
  | 2 => -841756427
  | 3 => -686778857
  | 4 => -5359573
  | _ => -69231

def ceilingZ : ℕ → ℤ
  | 0 => 24469435
  | 1 => 3235655
  | 2 => -20425477
  | 3 => -16665144
  | 4 => -130052
  | _ => -1683

def scaledTail6 (k : ℕ) : ℝ := rawTip k
def threshold6 (k : ℕ) : ℝ := ceilingZ k

theorem ceilings_checked6 (k : ℕ) (hk : k < 6) :
    let t := scaledTail6 k / 41 + 2*q^(lastGap k) * max 0 (-lo k) * q/(1-q)
    threshold6 k - 1 < t ∧ t ≤ threshold6 k := by
  interval_cases k <;> norm_num [lastGap,cut,threshold6,scaledTail6,rawTip,ceilingZ,lo,lowerZ,q]

theorem final_margin :
    (-69231:ℤ)*100^13+2*1595*59^14 = -6903343097980875115293993792410 ∧
    max (-42:ℤ) (max (-28) (ceilingZ 5)) = -28 := by
  norm_num [ceilingZ]

def majorant6 (k : ℕ) (C : ℝ) (j : ℕ) : ℝ :=
  q^j*C + (1-q^j)*(scaledTail6 k/41) -
    2*(j:ℝ)*q^(lastGap k)*q^j*lo k

theorem majorant_succ6 (k : ℕ) (C : ℝ) (j : ℕ) :
    majorant6 k C (j+1) = q*majorant6 k C j + (1-q)*(scaledTail6 k/41) -
      2*q^(lastGap k+j+1)*lo k := by
  simp only [majorant6,Nat.cast_succ,pow_succ,pow_add]
  ring

theorem majorant_bound6 (k : ℕ) (hk : k < 6) (C : ℝ)
    (tail : threshold6 k ≤ C) (j : ℕ) : majorant6 k C j ≤ C := by
  have hq : 0 ≤ q := by norm_num [q]
  have lt : q < 1 := by norm_num [q]
  have mm : -lo k ≤ max 0 (-lo k) := le_max_right ..
  have nonneg : 0 ≤ max 0 (-lo k) := le_max_left ..
  have input := (ceilings_checked6 k hk).2.trans tail
  have endtest :
      (1-q)*(scaledTail6 k/41) + 2*q^(lastGap k)*max 0 (-lo k)*q ≤ (1-q)*C := by
    have val := (div_le_iff₀ (sub_pos.mpr lt)).mp
      (show 2*q^(lastGap k)*max 0 (-lo k)*q/(1-q) ≤ C-scaledTail6 k/41 by
        linarith only [input])
    linarith only [val]
  exact EdenCascade.tail_ceiling q (q^(lastGap k)) (max 0 (-lo k))
    (lo k) C (scaledTail6 k/41) C j hq lt (pow_nonneg hq _) nonneg
    (by linarith only [mm]) le_rfl endtest

/-- Beyond saturation move the higher exterior row down by one.
Its coarse address stays fixed. The abstract input allows the previous
cap6 to be smaller as well. -/
theorem all_gaps6 {X : Type} (k : ℕ) (hk : k < 6)
    (gap : X → ℕ) (value cap6 : X → ℝ)
    (finite : ∀ x, gap x ≤ lastGap k → value x ≤ cap6 x)
    (tail : ∀ x, lastGap k < gap x → threshold6 k ≤ cap6 x)
    (previous : ∀ x, lastGap k < gap x → ∃ y,
      gap y + 1 = gap x ∧ cap6 y ≤ cap6 x ∧
      value x ≤ q * value y + (1-q)*(scaledTail6 k/41) - 2*q^(gap x)*lo k)
    (x : X) : value x ≤ cap6 x := by
  have aux (j : ℕ) (y : X) (hy : gap y = lastGap k + j) (c : cap6 y ≤ cap6 x) :
      value y ≤ majorant6 k (cap6 x) j := by
    induction j generalizing y with
    | zero =>
      simpa [majorant6] using (finite y (by omega)).trans c
    | succ j ih =>
      obtain ⟨z,hz,hc,step⟩ := previous y (by omega)
      have pred := ih z (by omega) (hc.trans c)
      rw [majorant_succ6]
      have p := mul_le_mul_of_nonneg_left pred (by norm_num [q] : 0 ≤ q)
      rw [hy,← Nat.add_assoc] at step
      linarith only [step,p]
  rcases le_or_gt (gap x) (lastGap k) with h|h
  · exact finite x h
  · exact (aux (gap x-lastGap k) x (by omega) le_rfl).trans
      (majorant_bound6 k hk (cap6 x) (tail x h) _)

/-- The new final cap imposes the full 28 units of slack on the last level. -/
def cap6 (R : Tables) {k : ℕ} (x : Word k) (m t : ℕ) : ℝ :=
  if k < 5 then R (k+1) (group x m t) else -28

structure Scan6 (g R : Tables) (W : Costs) : Prop where
  range : Bounds g
  same : ∀ k < 6, ∀ x : Word k, Good x → ∀ t ≤ cut k, Good (back x t) →
    equalCost W x t ≤ cap6 R x 0 t
  different : ∀ k < 6, ∀ x : Word k, Good x → ∀ m, 0 < m → m ≤ lastGap k →
    rounded W g x m + otherCost W x m ≤ cap6 R x m 0
  tip : ∀ k < 6, 41 * W k (firstTip k) (cut k) +
    200 * g k (lastTip k) = scaledTail6 k
  cell : ∀ k < 6, ∀ x : Word k, Good x → threshold6 k ≤ cap6 R x (lastGap k) 0

theorem gaps_info6 (k : ℕ) (hk : k < 6) :
    0 < lastGap k ∧ cut k ≤ lastGap k ∧ cut (k+1) ≤ lastGap k := by
  interval_cases k <;> norm_num [lastGap,cut]

theorem fixed_cell6 (R : Tables) {k : ℕ} (x : Word k) (m : ℕ)
    (hm : cut (k+1) ≤ m) :
    cap6 R x m 0 = cap6 R x (cut (k+1)) 0 := by
  have eq : group x m 0 = group x (cut (k+1)) 0 := by
    funext j
    unfold group
    split
    · rfl
    · omega
  unfold cap6
  rw [eq]

theorem scan_unbounded6 (g R : Tables) (W : Costs) (scan : Scan6 g R W)
    (k : ℕ) (hk : k < 6) (x : Word k) (hx : Good x) (m : ℕ) (hm : 0 < m) :
    rawCost W g x m ≤ cap6 R x m 0 := by
  obtain ⟨positive,hcut,hcoarse⟩ := gaps_info6 k hk
  let value := fun j : ℕ => rawCost W g x (j+1)
  let bound := fun j : ℕ => cap6 R x (j+1) 0
  have full : ∀ j, value j ≤ bound j := by
    apply all_gaps6 k hk (fun j => j+1) value bound
    · intro j hj
      exact (add_le_add_left (evolve_le W g x (j+1)) _).trans
        (scan.different k hk x hx (j+1) (by omega) hj)
    · intro j hj
      unfold bound
      rw [fixed_cell6 R x (j+1) (by omega),← fixed_cell6 R x (lastGap k) hcoarse]
      exact scan.cell k hk x hx
    · rintro (_|j) hj
      · omega
      refine ⟨j,rfl,?_,?_⟩
      · unfold bound
        rw [fixed_cell6 R x (j+1) (by omega),fixed_cell6 R x (j+1+1) (by omega)]
      · unfold value rawCost
        rw [evolve,fixed_other W x (j+1) (by omega),fixed_other W x (j+1+1) (by omega),
          fixed_raised x (j+1+1) (by omega)]
        have nonneg : 0 ≤ q^(j+1+1) := pow_nonneg (by norm_num [q]) _
        have low := mul_le_mul_of_nonneg_left ((scan.range k hk x hx).1) nonneg
        have tip := scan.tip k hk
        unfold q at *
        linarith only [low,tip]
  cases m with
  | zero => omega
  | succ j => exact full j

end Quinn
end
#print axioms Quinn.ceilings_checked6
#print axioms Quinn.final_margin
#print axioms Quinn.scan_unbounded6
