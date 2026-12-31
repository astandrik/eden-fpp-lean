import Q7TJoinTail

/-! The centered variance and the two-pair upper tail law of the flat row. -/
noncomputable section
namespace EdenQuad.Paid
open Finset
set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 20000000

def roll (f : ℤ → ℤ) : ℕ → ℤ
  | 0 => 0
  | i+1 => roll f i + f ((i:ℤ)-9)

theorem roll_eq (f : ℤ → ℤ) : roll f 19 = ∑ i ∈ stencil, f i := by
  have s : stencil = (range 19).image (fun i : ℕ ↦ (i:ℤ)-9) := by
    ext z
    simp only [stencil,mem_Icc,mem_image,mem_range]
    constructor
    · intro h
      exact ⟨(z+9).toNat,by omega,by omega⟩
    · rintro ⟨i,hi,rfl⟩
      omega
  rw [s, sum_image (by intro x _ y _ he; dsimp at he; omega)]
  suffices ∀ n, roll f n = ∑ i ∈ range n, f ((i:ℤ)-9) from this 19
  intro n
  induction n with
  | zero => simp [roll]
  | succ n ih => rw [roll,ih,sum_range_succ]

abbrev scale : ℕ := 10^26

def law (z : ℤ) := if -9 ≤ z ∧ z ≤ 9 then pLaw z else 0

theorem value_of_mem {z : ℤ} (h : z ∈ stencil) : law z = scalar z / (scale:ℝ) := by
  unfold law pLaw
  rw [if_pos (mem_Icc.mp h)]
  norm_num [scale]

theorem clear (f : ℤ → ℤ) :
    (∑ i ∈ stencil, law i * (f i:ℝ)) * (scale:ℝ) =
      (roll (fun i ↦ scalar i*f i) 19 : ℝ) := by
  rw [sum_mul,roll_eq,Int.cast_sum]
  apply sum_congr rfl
  intro i hi
  rw [value_of_mem hi, Int.cast_mul, Int.cast_natCast, div_mul_eq_mul_div,
    div_mul_cancel₀ _ (show (scale:ℝ) ≠ 0 by norm_num [scale])]

theorem stencilChecks :
    roll (fun i ↦ scalar i) 19 = (scale:ℤ) ∧
    (∀ k : Fin 19, scalar (9-(k.val:ℤ)) = scalar ((k.val:ℤ)-9)) ∧
    roll (fun i ↦ scalar i*i^2) 19 = 175377619665392200485693146 := by
  decide +kernel

theorem stencilLaw : StencilLaw law where
  positive := by
    intro z hz
    rw [value_of_mem hz]
    positivity
  unit := by
    have h := clear (fun _ ↦ 1)
    simp only [Int.cast_one,mul_one,stencilChecks.1,Int.cast_natCast] at h
    exact mul_right_cancel₀ (show (scale:ℝ) ≠ 0 by norm_num [scale]) (h.trans (one_mul _).symm)
  symm := by
    intro z hz
    obtain ⟨lo,hi⟩ := mem_Icc.mp hz
    have h : -z ∈ stencil := mem_Icc.mpr ⟨by omega,by omega⟩
    rw [value_of_mem hz,value_of_mem h]
    let k : Fin 19 := ⟨(z+9).toNat,by omega⟩
    have a : scalar (-z) = scalar z := by
      have q := stencilChecks.2.1 k
      rw [show 9-(k.val:ℤ) = -z by dsimp [k]; omega,
        show (k.val:ℤ)-9 = z by dsimp [k]; omega] at q
      exact q
    rw [a]

theorem variance_law : variance law = 87688809832696100242846573 / (5*10^25) := by
  have h := clear (fun i ↦ i^2)
  simp only [Int.cast_pow,stencilChecks.2.2] at h
  unfold variance
  apply mul_right_cancel₀ (show (scale:ℝ) ≠ 0 by norm_num [scale])
  rw [h]
  norm_num [scale]

def tailZ (r : Row01) (t : ℤ) : ℤ :=
  score01 r (fun q ↦ if t < q.1 then 1 else 0)

def freeZ (d : ℤ) : ℤ :=
  2 * (scale:ℤ) * roll (fun i ↦ scalar i * if d < i then 1 else 0) 19

theorem tail_test (r : Row01) (t : ℤ) :
    act (weights01 r) (tail t) * den01 = (tailZ r t : ℝ) := by
  apply act_weights01
  intro q
  simp [tail]

theorem free_test (x t : ℤ) :
    freeTail law x t * den01 = (freeZ (t-x) : ℝ) := by
  have h := clear (fun i ↦ if t-x < i then 1 else 0)
  unfold freeZ freeTail
  simp only [sub_lt_iff_lt_add']
  simp only [Int.cast_ite,Int.cast_one,Int.cast_zero,sub_lt_iff_lt_add'] at h
  rw [Int.cast_mul, ← h]
  norm_num [den01,scale]
  ring

theorem g0 (a : Atm) : G ground a = weights01 (table01 0 a) := by
  change weights01 (raw01 0 0 a) = _
  rw [raw01_zero]

theorem next_test (x t : ℤ) (r : Fin 4) :
    nextTail G x r t * den01 = (tailZ (table01 0 (some (x,r))) t : ℝ) := by
  rw [nextTail,g0,tail_test]

theorem move_test (r : Row01) (x t : ℤ) :
    tailZ (shiftRow01 x r) t = tailZ r (t-x) := by
  induction r with
  | nil => rfl
  | cons p r ih =>
    simp only [tailZ,shiftRow01,List.map_cons,score01] at ih ⊢
    rw [ih]
    simp only [sub_lt_iff_lt_add']

theorem low_known : ∀ k : Fin 3, ∀ h : Fin 3, ∀ r : Fin 4,
    tailZ (table01 0 (some ((k.val:ℤ)+1,r))) ((h.val:ℤ)+9) =
      freeZ (((h.val:ℤ)+9)-((k.val:ℤ)+1)) := by
  decide +kernel

def pairTail (x t : ℤ) (a b : Fin 4) : Prop :=
  tailZ (table01 0 (some (x,a))) t + tailZ (table01 0 (some (x,b))) t =
    2 * freeZ (t-x)

theorem high_known : ∀ k : Fin 9, ∀ h : Fin 12,
    pairTail ((k.val:ℤ)+4) ((h.val:ℤ)+9) 0 1 ∧
    pairTail ((k.val:ℤ)+4) ((h.val:ℤ)+9) 2 3 := by
  unfold pairTail
  decide +kernel

theorem free_known : ∀ k : Fin 19,
    (tailZ (free01 0) ((k.val:ℤ)-10) + tailZ (free01 1) ((k.val:ℤ)-10) =
      2 * freeZ ((k.val:ℤ)-10)) ∧
    (tailZ (free01 2) ((k.val:ℤ)-10) + tailZ (free01 3) ((k.val:ℤ)-10) =
      2 * freeZ ((k.val:ℤ)-10)) := by
  decide +kernel

end EdenQuad.Paid
#print axioms EdenQuad.Paid.variance_law
#print axioms EdenQuad.Paid.stencilLaw
#print axioms EdenQuad.Paid.low_known
#print axioms EdenQuad.Paid.high_known
#print axioms EdenQuad.Paid.free_known
