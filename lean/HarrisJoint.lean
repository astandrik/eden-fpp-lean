import HarrisPassage

/-! The three marginal estimates remain explicit. Harris' inequality and
the order between line and point passage times are derived below. -/
open MeasureTheory ProbabilityTheory Filter Set
open scoped ENNReal Topology

namespace EdenHarris
set_option autoImplicit false
set_option maxHeartbeats 1500000

noncomputable section

variable {Ω : Type} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]

/-- Subtract one early failure. Apply positive association only to late events. -/
theorem combine {A B C J : Set Ω} (mc : MeasurableSet C)
    (corr : P.real B * P.real C ≤ P.real (B ∩ C))
    (cover : Set.univ ⊆ (A ∪ (B ∪ C)) ∪ J) :
    (1-P.real B)*(1-P.real C)-P.real A ≤ P.real J := by
  have add := measureReal_union_add_inter (μ:=P) (s:=B) mc
  have p : 1 ≤ P.real (A ∪ (B ∪ C)) + P.real J := by
    rw [← probReal_univ (μ:=P)]
    exact (measureReal_mono cover).trans (measureReal_union_le _ _)
  have q : P.real (A ∪ (B ∪ C)) ≤ P.real A + P.real (B ∪ C) := measureReal_union_le _ _
  linarith only [p,q,corr,add]

/-- Nested families of finite routes on any countable edge set. -/
theorem joint {E : Type} [Countable E] {X : E → Ω → ℝ}
    (mx : ∀ i, Measurable (X i)) (ind : iIndepFun X P) (pos : ∀ i w, 0 ≤ X i w)
    {F G : Set (Finset E)} (sub : G ⊆ F) (ne : G.Nonempty) (a b c : ℝ) :
    (1-P.real {w | b ≤ passage X F w}) * (1-P.real {w | c ≤ passage X G w})
      - P.real {w | passage X F w ≤ a} ≤
      P.real {w | (a ≤ passage X F w ∧ passage X F w ≤ b) ∧
                   (a ≤ passage X G w ∧ passage X G w ≤ c)} := by
  have cor := late_harris mx ind pos (ne.mono sub) ne b c
  apply combine (measurableSet_le measurable_const (passage_meas mx G)) cor
  intro w _
  by_cases h : passage X F w ≤ a
  · exact Or.inl (Or.inl h)
  by_cases j : b ≤ passage X F w
  · exact Or.inl (Or.inr (Or.inl j))
  by_cases k : c ≤ passage X G w
  · exact Or.inl (Or.inr (Or.inr k))
  have aw := le_of_not_ge h
  exact Or.inr ⟨⟨aw,le_of_not_ge j⟩,aw.trans (passage_le pos sub ne w),le_of_not_ge k⟩

/-- Exact rational control with the three *outward rounded* marginal inputs. -/
theorem arithmetic :
    (1-(1253343628:ℝ)/10^12) * (1-3660463391/10^12) - 17615828/10^12 =
        995073164971466637122548/10^24 ∧
    (995073164971:ℝ)/10^12 ≤ 995073164971466637122548/10^24 ∧
    (995068577153:ℝ)/10^12 < 995073164971/10^12 := by
  norm_num

/-- A horizontal bond is indexed by its left endpoint and false, a vertical
bond by its lower endpoint and true. Each orientation uses the same variable. -/
abbrev Bond := (ℤ × ℤ) × Bool

/-- Undirected trails from the origin. No edge may be used twice. -/
inductive Trail : ℤ → ℤ → Finset Bond → Prop where
  | start : Trail 0 0 ∅
  | east {x y : ℤ} {s : Finset Bond} (p : Trail x y s) (fresh : ((x,y),false) ∉ s) :
      Trail (x+1) y (insert ((x,y),false) s)
  | west {x y : ℤ} {s : Finset Bond} (p : Trail x y s) (fresh : ((x-1,y),false) ∉ s) :
      Trail (x-1) y (insert ((x-1,y),false) s)
  | north {x y : ℤ} {s : Finset Bond} (p : Trail x y s) (fresh : ((x,y),true) ∉ s) :
      Trail x (y+1) (insert ((x,y),true) s)
  | south {x y : ℤ} {s : Finset Bond} (p : Trail x y s) (fresh : ((x,y-1),true) ∉ s) :
      Trail x (y-1) (insert ((x,y-1),true) s)

def toLine (n : ℕ) : Set (Finset Bond) := {s | ∃ y, Trail n y s}
def toPoint (n : ℕ) : Set (Finset Bond) := {s | Trail n 0 s}

theorem point_subset (n : ℕ) : toPoint n ⊆ toLine n :=
  fun _ h ↦ ⟨0,h⟩

theorem point_nonempty (n : ℕ) : (toPoint n).Nonempty := by
  suffices ∃ s, Trail n 0 s ∧ ∀ e ∈ s, e.1.1 < (n:ℤ) by
    obtain ⟨s,h,_⟩ := this
    exact ⟨s,h⟩
  induction n with
  | zero => exact ⟨∅,Trail.start,by simp⟩
  | succ n ih =>
    obtain ⟨s,p,h⟩ := ih
    have fresh : (((n:ℤ),0),false) ∉ s := fun he ↦ lt_irrefl _ (h _ he)
    rw [Nat.cast_succ]
    refine ⟨_,Trail.east p fresh,?_⟩
    intro e he
    rcases Finset.mem_insert.mp he with rfl|hs
    · exact lt_add_one _
    exact (h e hs).trans (lt_add_one _)

/-- Paper (6) on a common square-lattice probability space. No association or
line-versus-point hypothesis appears in the statement. -/
theorem square_joint {X : Bond → Ω → ℝ}
    (mx : ∀ i, Measurable (X i)) (ind : iIndepFun X P) (pos : ∀ i w, 0 ≤ X i w)
    (n : ℕ) (a b c : ℝ) :
    (1-P.real {w | b ≤ passage X (toLine n) w}) *
        (1-P.real {w | c ≤ passage X (toPoint n) w}) -
        P.real {w | passage X (toLine n) w ≤ a} ≤
      P.real {w | (a ≤ passage X (toLine n) w ∧ passage X (toLine n) w ≤ b) ∧
                   (a ≤ passage X (toPoint n) w ∧ passage X (toPoint n) w ≤ c)} :=
  joint mx ind pos (point_subset n) (point_nonempty n) a b c

/-- Numerical line-and-point bound at one million columns. Only the three
marginals are external mathematical estimates. -/
theorem million {X : Bond → Ω → ℝ}
    (mx : ∀ i, Measurable (X i)) (ind : iIndepFun X P) (pos : ∀ i w, 0 ≤ X i w)
    (early : P.real {w | passage X (toLine 1000000) w ≤ 384326} ≤ 17615828/10^12)
    (line : P.real {w | 435810 ≤ passage X (toLine 1000000) w} ≤ 1253343628/10^12)
    (axis : P.real {w | 439165 ≤ passage X (toPoint 1000000) w} ≤ 3660463391/10^12) :
    995073164971/10^12 ≤
      P.real {w | (384326 ≤ passage X (toLine 1000000) w ∧
                   passage X (toLine 1000000) w ≤ 435810) ∧
                  (384326 ≤ passage X (toPoint 1000000) w ∧
                   passage X (toPoint 1000000) w ≤ 439165)} := by
  refine le_trans ?_ (square_joint mx ind pos 1000000 384326 435810 439165)
  have exactBound := arithmetic.2.1
  rw [← arithmetic.1] at exactBound
  refine exactBound.trans (sub_le_sub ?_ early)
  exact mul_le_mul (sub_le_sub_left line _) (sub_le_sub_left axis _)
    (by norm_num) (sub_nonneg.mpr measureReal_le_one)

end
end EdenHarris
