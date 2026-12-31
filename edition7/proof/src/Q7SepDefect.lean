import Q7SepCost

/-! A bound on the missing mass is sharper than counting the support. It costs only 416 integer comparisons. -/
noncomputable section
namespace EdenQuad.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

theorem defect_416 : ∀ t : Fin 416, K - mass01 (rounded (prof t.val)) ≤ 31 := by
  decide +kernel

theorem defect (t : ℕ) : K - mass01 (rounded (prof t)) ≤ 31 := by
  let a := t%416
  have b : a<416 := Nat.mod_lt _ (by decide)
  have k : prof t = prof a := by
    dsimp only [prof,a]
    have e : t%416%104=t%104 := by omega
    congr 1
    · exact Fin.ext (by dsimp; omega)
    · rw [e]
    · exact Fin.ext (by dsimp; omega)
  rw [k]
  exact defect_416 ⟨a,b⟩

theorem complement_value (t : ℕ) (m : ℝ) (f : Pt → ℝ) :
    prob t (fun x ↦ m - f x) = m - prob t f := by
  have one : act (weights01 (prof t)) (fun _ ↦ 1) = 1 := by
    apply mul_right_cancel₀ den01_real_pos.ne'
    rw [act_one01,unit_profile,Int.cast_natCast,one_mul]
  have h : act (weights01 (prof t)) (fun _ ↦ m) = m := by
    simpa only [mul_one,one] using act_mul (weights01 (prof t)) m (fun _ ↦ 1)
  have eq : prob t (fun x ↦ m - f x) + prob t f = m := by
    unfold prob
    rw [← act_add]
    exact (act_congr _ (g:=fun _ ↦ m) (fun p _ ↦ sub_add_cancel m (f p.2))).trans h
  exact eq_sub_of_add_eq eq

theorem complement_num (t : ℕ) (m : ℤ) (f : Pt → ℤ) :
    cost t (fun x ↦ m - f x) = mass01 (rounded (prof t))*m - cost t f := by
  rw [← cost_constant]
  unfold cost
  generalize rounded (prof t) = u
  induction u with
  | nil => simp [score01]
  | cons x u ih =>
    rw [score01,ih,score01,score01]
    ring

theorem upper31 (t : ℕ) (f : Pt → ℤ) {m : ℤ} (hm : 0 ≤ m)
    (bound : ∀ p ∈ prof t, f p.2 ≤ m) :
    prob t (fun p ↦ (f p:ℝ)) * K ≤ (cost t f:ℝ) + 31 * (m:ℝ) := by
  have d := weighted (t:=t) (f:=fun x ↦ m - f x)
    (g:=fun x ↦ (m:ℝ) - f x) (fun p hp ↦
      ⟨(Int.cast_sub _ _).le,sub_nonneg.mpr (by exact_mod_cast bound p hp)⟩)
  rw [complement_num,complement_value,Int.cast_sub,Int.cast_mul] at d
  have v : (K:ℝ) - mass01 (rounded (prof t)) ≤ 31 := by exact_mod_cast defect t
  linarith only [d,mul_le_mul_of_nonneg_right v (by exact_mod_cast hm : (0:ℝ) ≤ m)]

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.defect_416
#print axioms EdenQuad.GridFee.upper31
