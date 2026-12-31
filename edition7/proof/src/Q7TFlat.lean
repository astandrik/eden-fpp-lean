import Q7TStencil

/-! All thresholds and all incoming labels for the flat starting row. -/
noncomputable section
namespace EdenQuad.Paid
open Finset
set_option autoImplicit false
set_option maxRecDepth 15000
set_option maxHeartbeats 60000000

def massAtZ (r : Row01) (x : ℤ) (a : Fin 4) : ℤ :=
  score01 r (fun q ↦ if q=(x,a) then 1 else 0)

theorem mass_eq (r : Row01) (x : ℤ) (a : Fin 4) :
    act (weights01 r) (weight x a) * den01 = (massAtZ r x a : ℝ) := by
  apply act_weights01
  intro q
  simp [weight]

theorem mass_shift (r : Row01) (i x : ℤ) (a : Fin 4) :
    massAtZ (shiftRow01 i r) x a = massAtZ r (x-i) a := by
  induction r with
  | nil => rfl
  | cons p r ih =>
    simp only [massAtZ,shiftRow01,List.map_cons,score01] at ih ⊢
    rw [ih]
    have h : (i+p.2.1,p.2.2) = (x,a) ↔ p.2 = (x-i,a) := by
      simp [Prod.ext_iff, ← sub_eq_iff_eq_add', eq_comm]
    simp only [h]

def bal (l : Row01) (x : ℤ) : Prop :=
  massAtZ l x 0 = massAtZ l x 1 ∧ massAtZ l x 2 = massAtZ l x 3

theorem balanced0 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((0:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced1 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((1:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced2 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((2:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced3 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((3:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced4 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((4:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced5 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((5:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced6 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((6:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced7 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((7:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced8 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((8:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced9 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((9:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced10 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((10:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced11 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((11:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced12 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((12:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced13 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((13:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced14 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((14:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced15 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((15:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced16 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((16:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced17 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((17:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced18 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((18:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced19 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((19:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced20 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((20:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced21 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((21:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced22 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((22:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem balanced23 : ∀ r : Fin 4, ∀ h : Fin 18,
    bal (center01 0 ((23:ℤ)-11) r) ((h.val:ℤ)+4) := by unfold bal; decide +kernel

theorem neutral_window :
    ∀ j : Fin 24, ∀ r : Fin 4, ∀ h : Fin 18,
        bal (center01 0 ((j.val:ℤ)-11) r) ((h.val:ℤ)+4) := by
  intro j
  fin_cases j
  · exact balanced0
  · exact balanced1
  · exact balanced2
  · exact balanced3
  · exact balanced4
  · exact balanced5
  · exact balanced6
  · exact balanced7
  · exact balanced8
  · exact balanced9
  · exact balanced10
  · exact balanced11
  · exact balanced12
  · exact balanced13
  · exact balanced14
  · exact balanced15
  · exact balanced16
  · exact balanced17
  · exact balanced18
  · exact balanced19
  · exact balanced20
  · exact balanced21
  · exact balanced22
  · exact balanced23

theorem neutral_ends :
    (∀ h : Fin 18, bal (blank01 0) ((h.val:ℤ)+4)) ∧
    (∀ h : Fin 19, ∀ r : Fin 4, bal (free01 r) ((h.val:ℤ)-9)) := by
  unfold bal
  decide +kernel

theorem neutral_outside (l : Row01) (x : ℤ)
    (hx : ∀ t ∈ l, t.2.1 ≠ x) : bal l x := by
  have h (r : Fin 4) : massAtZ l x r = 0 := by
    unfold massAtZ
    rw [Join.score_eq l _ (fun _ ↦ 0) (by
      intro t ht
      rw [if_neg (show t.2 ≠ (x,r) from fun e ↦ hx t ht (congrArg Prod.fst e))])]
    rw [Join.score_const,mul_zero]
  exact ⟨(h _).trans (h _).symm, (h _).trans (h _).symm⟩

theorem neutral_all (a : Atm) (x : ℤ) (hx : 4 ≤ x) : bal (table01 0 a) x := by
  have base : bal (blank01 0) x := by
    by_cases h : x ≤ 21
    · let k : Fin 18 := ⟨(x-4).toNat, by omega⟩
      simpa only [show (k.val:ℤ)+4 = x by dsimp [k]; omega] using neutral_ends.1 k
    · apply neutral_outside
      intro p hp
      have := Join.blank_span 0 p hp
      omega
  rcases a with _ | ⟨i,r⟩
  · exact base
  rw [table01]
  split
  · exact base
  split
  · let j : Fin 24 := ⟨(i+11).toNat,by omega⟩
    have e : (j.val:ℤ)-11 = i := by dsimp [j]; omega
    by_cases h : x ≤ 21
    · let k : Fin 18 := ⟨(x-4).toNat, by omega⟩
      simpa only [show (k.val:ℤ)+4 = x by dsimp [k]; omega,e] using neutral_window j r k
    · apply neutral_outside
      intro p hp
      have hh := Join.center_span 0 j r
      rw [e] at hh
      have := hh p hp
      omega
  · suffices bal (free01 r) (x-i) by simpa only [bal,mass_shift] using this
    by_cases h : -9 ≤ x-i ∧ x-i ≤ 9
    · let k : Fin 19 := ⟨(x-i+9).toNat,by omega⟩
      simpa only [show (k.val:ℤ)-9=x-i by dsimp [k]; omega] using neutral_ends.2 k r
    · apply neutral_outside
      intro p hp
      have := Join.free_span r p hp
      omega

theorem tail_high (l : Row01) (t : ℤ) (h : ∀ q ∈ l, q.2.1 ≤ t) :
    tailZ l t = 0 := by
  unfold tailZ
  rw [Join.score_eq l _ (fun _ ↦ 0) (by
    intro p hp
    rw [if_neg (not_lt.mpr (h p hp))])]
  rw [Join.score_const,mul_zero]

theorem free_high (d : ℤ) (h : 9 ≤ d) : freeZ d = 0 := by
  rw [freeZ,roll_eq,sum_eq_zero,mul_zero]
  intro z hz
  rw [if_neg (not_lt.mpr (le_trans (mem_Icc.mp hz).2 h)),mul_zero]

theorem shift_low (d : ℤ) (h : d < -10) (a : Fin 4) :
    tailZ (free01 a) d = tailZ (free01 a) (-10) := by
  apply Join.score_eq
  intro p hp
  have := Join.free_span a p hp
  rw [if_pos (by omega),if_pos (by omega)]

theorem free_low (d : ℤ) (h : d < -10) : freeZ d = freeZ (-10) := by
  rw [freeZ,freeZ,roll_eq,roll_eq]
  congr 1
  refine sum_congr rfl (fun i hi ↦ ?_)
  have := (mem_Icc.mp hi).1
  rw [if_pos (by omega),if_pos (by omega)]

theorem low_all (x t : ℤ) (hx : x ≤ 3) (ht : 9 ≤ t) (r : Fin 4) :
    tailZ (table01 0 (some (x,r))) t = freeZ (t-x) := by
  by_cases hu : 9 ≤ t-x
  · rw [free_high _ hu]
    apply tail_high
    intro q hq
    have := Join.span 0 x r q hq
    omega
  let k : Fin 3 := ⟨(x-1).toNat, by omega⟩
  let h : Fin 3 := ⟨(t-9).toNat, by omega⟩
  simpa only [show (k.val:ℤ)+1=x by dsimp [k]; omega,
    show (h.val:ℤ)+9=t by dsimp [h]; omega] using low_known k h r

theorem high_all (x t : ℤ) (hx : 4 ≤ x) (ht : 9 ≤ t) :
    pairTail x t 0 1 ∧ pairTail x t 2 3 := by
  by_cases hu : 9 ≤ t-x
  · have z (r : Fin 4) : tailZ (table01 0 (some (x,r))) t = 0 := by
      apply tail_high
      intro q hq
      have := Join.span 0 x r q hq
      omega
    simp only [pairTail,z,free_high _ hu,mul_zero,add_zero,and_self]
  by_cases h : x ≤ 12
  · let k : Fin 9 := ⟨(x-4).toNat,by omega⟩
    let m : Fin 12 := ⟨(t-9).toNat,by omega⟩
    simpa only [show (k.val:ℤ)+4=x by dsimp [k]; omega,
      show (m.val:ℤ)+9=t by dsimp [m]; omega] using high_known k m
  simp only [pairTail,Join.table_free 0 x _ (by omega),move_test]
  by_cases hl : -10 ≤ t-x
  · let m : Fin 19 := ⟨(t-x+10).toNat,by omega⟩
    simpa only [show (m.val:ℤ)-10=t-x by dsimp [m]; omega] using free_known m
  · simp only [shift_low (t-x) (by omega),free_low (t-x) (by omega)]
    exact free_known 0

theorem flat : Flat G law where
  start := by
    intro t ht
    apply mul_right_cancel₀ den01_real_pos.ne'
    rw [g0,tail_test,zero_mul,tail_high,Int.cast_zero]
    intro q hq
    exact (Join.blank_span 0 q hq).2.trans (by omega)
  neutral := by
    intro a x hx
    obtain ⟨a1,a2⟩ := neutral_all a x hx
    constructor
    · apply mul_right_cancel₀ den01_real_pos.ne'
      rw [g0,mass_eq,mass_eq,a1]
    · apply mul_right_cancel₀ den01_real_pos.ne'
      rw [g0,mass_eq,mass_eq,a2]
  low := by
    intro x t hx ht r
    apply mul_right_cancel₀ den01_real_pos.ne'
    rw [next_test,free_test,low_all x t hx ht r]
  high := by
    intro x t hx ht
    have a := high_all x t hx ht
    unfold pairTail at a
    constructor
    · apply mul_right_cancel₀ den01_real_pos.ne'
      rw [add_mul,next_test,next_test,mul_assoc,free_test,← Int.cast_add,a.1]
      push_cast
      rfl
    · apply mul_right_cancel₀ den01_real_pos.ne'
      rw [add_mul,next_test,next_test,mul_assoc,free_test,← Int.cast_add,a.2]
      push_cast
      rfl

end EdenQuad.Paid
#check EdenQuad.Paid.flat
#print axioms EdenQuad.Paid.flat
