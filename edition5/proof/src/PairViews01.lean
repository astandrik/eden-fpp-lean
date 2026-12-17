import Views01

/-! A finite set of representatives, uniform for all functions with the same
read interval. The lower and upper tail values may depend on the function. -/

noncomputable section
namespace EdenForty
set_option autoImplicit false
set_option maxHeartbeats 2500000
set_option maxRecDepth 8192

def Tail01 (L U : ℤ) (f : Atm → ℝ) : Prop :=
  ∃ a b : ℝ, (∀ p : Pt, p.1 < L → f (some p) = a) ∧ (∀ p : Pt, U < p.1 → f (some p) = b)

abbrev ViewBox01 (L U : ℤ) :=
  Option (Fin 101 × ↥(Finset.Icc (L-22) (U+10)))

def boxView01 {L U : ℤ} : ViewBox01 L U → View
  | none => none
  | some (j,h) => some (sample01 j h.val)

theorem boxView01_some {L U : ℤ} (j : Fin 101) (h : ↥(Finset.Icc (L-22) (U+10)))
    (f : Atm → ℝ) :
    view g01 f (boxView01 (L := L) (U := U) (some (j,h))) = act (form01 j h.val) f := by
  change act (g01 (sample01 j h.val).1 (sample01 j h.val).2) f = _
  rw [sample01_exact]

/-- One and the same representative works for every test with these tail cutoffs. -/
theorem view01_representative (L U : ℤ) (hu : L ≤ U) (v : View) :
    ∃ q : ViewBox01 L U, ∀ f, Tail01 L U f →
      view g01 f v = view g01 f (boxView01 q) := by
  rcases v with _ | ⟨i,x⟩
  · exact ⟨none, fun _ _ ↦ rfl⟩
  obtain ⟨j,h,e⟩ := raw01_form i x
  let k := max (L-22) (min h (U+10))
  have hk : k ∈ Finset.Icc (L-22) (U+10) := by
    apply Finset.mem_Icc.mpr
    unfold k
    omega
  refine ⟨some (j,⟨k,hk⟩), ?_⟩
  rintro f ⟨a,b,lo,hi⟩
  rw [boxView01_some]
  change act (g01 i x) f = act (form01 j k) f
  rw [g01, e]
  change act (form01 j h) f = act (form01 j k) f
  have hb := shape01_bounds j
  by_cases hl : h < L-22
  · have hkl : k = L-22 := by unfold k; omega
    rw [act_form01_below j h L f a lo (by omega), act_form01_below j k L f a lo (by omega)]
  by_cases hr : U+10 < h
  · have hkr : k = U+10 := by unfold k; omega
    rw [act_form01_above j h U f b hi (by omega), act_form01_above j k U f b hi (by omega)]
  rw [show k = h by unfold k; omega]

theorem view01_box_iff (L U : ℤ) (hu : L ≤ U) (f : Atm → ℝ) (hf : Tail01 L U f)
    (P : ℝ → Prop) :
    (∀ v, P (view g01 f v)) ↔
    ∀ q : ViewBox01 L U, P (view g01 f (boxView01 q)) := by
  refine ⟨fun h q ↦ h (boxView01 q), ?_⟩
  intro h v
  obtain ⟨q,eq⟩ := view01_representative L U hu v
  rw [eq f hf]
  exact h q

theorem view01_outer_tail (K : Two) (L U : ℤ)
    (rows : ∀ b, Tail01 L U (fun a ↦ K a b)) (y : View) :
    Tail01 L U (fun a ↦ view g01 (K a) y) := by
  let l : Pt := (L-1,0)
  let u : Pt := (U+1,0)
  refine ⟨view g01 (K (some l)) y, view g01 (K (some u)) y, ?_, ?_⟩
  · intro p hp
    have e : K (some p) = K (some l) := by
      funext b
      obtain ⟨_,_,lo,_⟩ := rows b
      exact (lo p hp).trans (lo l (by dsimp [l]; omega)).symm
    exact congrArg (fun f ↦ view g01 f y) e
  · intro p hp
    have e : K (some p) = K (some u) := by
      funext b
      obtain ⟨_,_,_,hi⟩ := rows b
      exact (hi p hp).trans (hi u (by dsimp [u]; omega)).symm
    exact congrArg (fun f ↦ view g01 f y) e

/-- Exact Cartesian reduction. No common tail value across different rows or
columns is assumed, and neither tail is required to agree with the blank input. -/
theorem view01_pair_iff (K : Two) (L U R V : ℤ) (hu : L ≤ U) (hv : R ≤ V)
    (rows : ∀ b, Tail01 L U (fun a ↦ K a b)) (cols : ∀ a, Tail01 R V (K a))
    (P : ℝ → Prop) :
    (∀ x y, P (view g01 (fun a ↦ view g01 (K a) y) x)) ↔
      ∀ (p : ViewBox01 L U) (q : ViewBox01 R V),
        P (view g01 (fun a ↦ view g01 (K a) (boxView01 q)) (boxView01 p)) := by
  refine ⟨fun h p q ↦ h (boxView01 p) (boxView01 q), ?_⟩
  intro h x y
  obtain ⟨p,hp⟩ := view01_representative L U hu x
  obtain ⟨q,hq⟩ := view01_representative R V hv y
  have left := hp _ (view01_outer_tail K L U rows y)
  have right : (fun a ↦ view g01 (K a) y) =
      (fun a ↦ view g01 (K a) (boxView01 q)) := funext fun a ↦ hq _ (cols a)
  rw [left, right]
  exact h p q

end EdenForty

#check EdenForty.view01_pair_iff
#print axioms EdenForty.view01_pair_iff
#print axioms EdenForty.view01_representative
