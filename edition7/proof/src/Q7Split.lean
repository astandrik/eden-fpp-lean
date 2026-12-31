import Q7Rate

/-! Sum the physical rows and include both fixed exterior rows only in the formal drift. -/
noncomputable section
open OAI.PlanarFPP EdenRect Finset
namespace EdenQuad.Phys
open scoped Classical
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 16000

variable {T L : ℕ} {f : Field} {x y z : ℤ}

def increment (U : Field → ℝ) (f : Field) (y : ℤ) (k : Row) :=
  U (Function.update f y k) - U f

def incoming (U : Field → ℝ) (f : Field) (y z : ℤ) :=
  vertical (f y) (f z) (increment U f y)

def horizontal (U : Field → ℝ) (f : Field) (y : ℤ) :=
  increment U f y (east (f y))

def interior (U : Field → ℝ) (f : Field) (y : ℤ) :=
  incoming U f y (y+1) + incoming U f (y+1) y

theorem row_sum (len : L ≤ 2*T) (ok : Valid T L f) (pen : Below T L f)
    (hy : inside T y) (U : Field → ℝ) :
    (∑ x ∈ coord T (4*T), receives T f y x * (U (changed f y x) - U f)) =
      horizontal U f y + incoming U f y (y-1) + incoming U f y (y+1) := by
  have side (z : ℤ) :
      (∑ x ∈ coord T (4*T), directed (f y) (f z) x * (U (changed f y x) - U f)) =
        incoming U f y z :=
    directed_sum len ok hy z (increment U f y)
  simp only [count ok hy,add_mul,sum_add_distrib,side]
  have next : (f y).h+1 ∈ coord T (4*T) := by
    have lo := (ok.fit y hy).1
    have hi := pen y hy
    apply along.mpr
    omega
  have eq : amend (f y) ((f y).h+1) = east (f y) := by
    simp [amend,rise,east]
  simp only [hit,ite_mul,zero_mul,one_mul,sum_ite_eq',if_pos next]
  rw [horizontal,increment,changed,eq]

theorem physical_sum (len : L ≤ 2*T) (s : State T L) (pen : Below T L s.val)
    (U : Field → ℝ) :
    (faster len).rate (fun q ↦ U q.val) s =
      ∑ y ∈ coord T (2*T), (horizontal U s.val y +
        incoming U s.val y (y-1) +
        incoming U s.val y (y+1)) := by
  let A := sites T s.val
  let g := fun p : Vertex ↦ U (changed s.val p.2 p.1) - U s.val
  have eq : (faster len).rate (fun q ↦ U q.val) s =
      ∑ e ∈ boundaryEdges T A, g (outside A e.val) := by
    change (∑ e ∈ boundaryEdges T A, (U (advance s e).val - U s.val)) +
      (∑ _ ∈ (∅ : Finset Unit), (U s.val-U s.val)) = _
    rw [sum_empty,add_zero]
    apply sum_congr rfl
    intro e he
    rw [advance_eq s pen he]
  rw [eq,boundary_sum (show A ⊆ nodes T from fun _ hp ↦ (mem_sites.mp hp).1),
      nodes,sum_product,sum_comm]
  refine sum_congr rfl ?_
  intro y hy
  have inner := across.mp hy
  rw [← row_sum len s.property pen inner U]
  exact sum_congr rfl (fun x hx ↦ sum_dirs len s.property inner hx (g (x,y)))

theorem coord_sum (T : ℕ) (u : ℤ → ℝ) :
    (∑ y ∈ coord T (2*T), u y) = ∑ i ∈ range (2*T+1), u (-(T:ℤ)+i) := by
  rw [coord,sum_image]
  · exact sum_congr rfl fun k _ ↦ congrArg u (by omega)
  · intro a _ b _ h
    change (a:ℤ) - T = (b:ℤ) - T at h
    omega

theorem cut_sides (T : ℕ) (v : ℤ → ℤ → ℝ) :
    (∑ y ∈ coord T (2*T),
      ((if inside T (y-1) then v y (y-1) else 0) +
      (if inside T (y+1) then v y (y+1) else 0))) =
      ∑ k ∈ range (2*T), (v (-(T:ℤ)+k) (-(T:ℤ)+k+1) + v (-(T:ℤ)+k+1) (-(T:ℤ)+k)) := by
  rw [coord_sum,sum_add_distrib,sum_range_succ',sum_range_succ (f:=fun i ↦
    if inside T (-(T:ℤ)+i+1) then v (-(T:ℤ)+i) (-(T:ℤ)+i+1) else 0)]
  rw [Nat.cast_zero,add_zero,if_neg (show ¬inside T (-(T:ℤ)-1) by unfold inside; omega),
    if_neg (show ¬inside T (-(T:ℤ)+((2*T:ℕ):ℤ)+1) by unfold inside; omega),
    add_zero,add_zero,← sum_add_distrib]
  apply sum_congr rfl
  intro i hi
  have r := mem_range.mp hi
  rw [Nat.cast_succ,← add_assoc,add_sub_cancel_right,
    if_pos (by unfold inside; omega),if_pos (by unfold inside; omega),add_comm]

def energy (U : Field → ℝ) (T : ℕ) (f : Field) :=
  (∑ k ∈ range (2*T+1), horizontal U f (-(T:ℤ)+k)) +
    ∑ k ∈ range (2*T), interior U f (-(T:ℤ)+k)

def formalRow (U : Field → ℝ) (f : Field) (T : ℕ) (y : ℤ) :=
  horizontal U f y +
    (if inside T (y-1) then incoming U f y (y-1) else 0) +
    (if inside T (y+1) then incoming U f y (y+1) else 0)

theorem formal_sum (U : Field → ℝ) (f : Field) (T : ℕ) :
    (∑ y ∈ coord T (2*T), formalRow U f T y) = energy U T f := by
  unfold formalRow energy
  simp_rw [add_assoc (horizontal U f _) (if _ then _ else 0) (if _ then _ else 0)]
  rw [sum_add_distrib,coord_sum T (horizontal U f),cut_sides]
  rfl

theorem vertical_nonneg (i j : Row) {b : Row → ℝ} (h : ∀ k, 0 ≤ b k) :
    0 ≤ vertical i j b := by
  have p : 0 ≤ frontPay i j := by unfold frontPay; split_ifs <;> norm_num
  have q : 0 ≤ backPay i j := by unfold backPay; split_ifs <;> norm_num
  exact add_nonneg (add_nonneg (sum_nonneg (fun _ _ ↦ by split; exact h _; exact le_rfl))
      (mul_nonneg p (h _))) (mul_nonneg q (h _))

theorem rate_le (len : L ≤ 2*T) (s : State T L) (pen : Below T L s.val)
    (U : Field → ℝ)
    (outside_nonneg : ∀ y, inside (T+1) y → ¬inside T y → ∀ k, 0 ≤ increment U s.val y k) :
    (faster len).rate (fun q ↦ U q.val) s ≤ energy U (T+1) s.val := by
  rw [physical_sum len s pen U,← formal_sum]
  refine le_trans (b := ∑ y ∈ coord T (2*T), formalRow U s.val (T+1) y) ?_ ?_
  · apply le_of_eq
    apply sum_congr rfl
    intro y hy
    have inn := across.mp hy
    rw [formalRow,if_pos (near_ext inn (Or.inl rfl)).1,if_pos (near_ext inn (Or.inr rfl)).1]
  · apply sum_le_sum_of_subset_of_nonneg (fun y hy ↦ across.mpr (larger (across.mp hy)))
    intro y inn out
    have h := outside_nonneg y (across.mp inn) (fun e ↦ out (across.mpr e))
    have nonneg (z : ℤ) :
        0 ≤ if inside (T+1) z then incoming U s.val y z else 0 := by
      split
      · exact vertical_nonneg _ _ h
      exact le_rfl
    exact add_nonneg (add_nonneg (h _) (nonneg _)) (nonneg _)

end EdenQuad.Phys
#print axioms EdenQuad.Phys.physical_sum
#print axioms EdenQuad.Phys.cut_sides
#print axioms EdenQuad.Phys.rate_le
