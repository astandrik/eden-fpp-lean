import TriRate

/-! Sum the directed contributions over the open strip. -/
noncomputable section
open OAI.PlanarFPP EdenRect Finset
namespace EdenTri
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
      horizontal U f y +
        (if inside T (y-1) then incoming U f y (y-1) else 0) +
        (if inside T (y+1) then incoming U f y (y+1) else 0) := by
  have side (z : ℤ) :
      (∑ x ∈ coord T (4*T), cost T f y z x * (U (changed f y x) - U f)) =
        if inside T z then incoming U f y z else 0 := by
    by_cases hz : inside T z
    · simp only [cost,if_pos hz]
      exact directed_sum len ok hy hz (increment U f y)
    · simp [cost,hz]
  simp only [count ok hy,add_mul,sum_add_distrib,side]
  have next : (f y).h+1 ∈ coord T (4*T) := by
    have lo := (ok.1 y hy).1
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
        (if inside T (y-1) then incoming U s.val y (y-1) else 0) +
        (if inside T (y+1) then incoming U s.val y (y+1) else 0)) := by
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

theorem rate_identity (len : L ≤ 2*T) (s : State T L) (pen : Below T L s.val)
    (U : Field → ℝ) :
    (faster len).rate (fun q ↦ U q.val) s = energy U T s.val := by
  rw [physical_sum len s pen U,energy]
  simp_rw [add_assoc (horizontal U s.val _) (if _ then _ else 0) (if _ then _ else 0)]
  rw [sum_add_distrib,coord_sum T (horizontal U s.val),cut_sides]
  rfl

end EdenTri
#print axioms EdenTri.physical_sum
#print axioms EdenTri.cut_sides
#print axioms EdenTri.rate_identity
