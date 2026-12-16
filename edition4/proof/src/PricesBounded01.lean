import EdgeTails01
import Integer01

/-! Small numerical bounds used before reducing a signed polynomial to its lanes. -/
noncomputable section
namespace EdenForty.Packed
set_option autoImplicit false
set_option maxHeartbeats 7000000
set_option maxRecDepth 20000

def bounded (g : List (List ℤ)) (v : ℤ) : Bool :=
  g.all fun r ↦ r.all fun z ↦ decide (-v ≤ z ∧ z ≤ v)

private theorem lookup {α : Type} (p : α → Bool) (x : α) (t : List α)
    (h : t.all p = true) (hx : p x = true) (i : ℕ) : p (t.getD i x) = true := by
  induction t generalizing i with
  | nil => simp [hx]
  | cons a r ih =>
    simp only [List.all_cons, Bool.and_eq_true] at h
    cases i with
    | zero => simpa using h.1
    | succ i => simpa using ih h.2 i

theorem bounded_get {g : List (List ℤ)} {v : ℤ} (hv : 0 ≤ v) (h : bounded g v = true)
    (i j : ℕ) : |(g.getD i []).getD j 0| ≤ v := by
  let p (z : ℤ) := decide (-v ≤ z ∧ z ≤ v)
  have u := lookup (fun r : List ℤ ↦ r.all p) [] g h rfl i
  exact abs_le.mpr (of_decide_eq_true (lookup p 0 _ u (by simp [p,hv]) j))

theorem check_flux : bounded j01Grid (3*10^52) = true := by decide +kernel
theorem check_skew : bounded s01Grid (2*10^78) = true := by decide +kernel
theorem check_join : bounded joinGrid01 (10^26) = true := by decide +kernel

theorem j01_bound (a b : Atm) : |j01 a b| ≤ 3 := by
  have hc : |fluxCap01| ≤ 3*10^52 := by
    rw [abs_le]
    decide +kernel
  have ht (d : ℤ) (s t : Fin 4) : |topFlux01 d s t| ≤ 3*10^52 := by
    unfold topFlux01
    split
    · exact hc
    · exact bounded_get (by norm_num) check_flux _ _
  have h : |fluxInt01 a b| ≤ 3*10^52 := by
    rcases a with _ | ⟨x,s⟩ <;> rcases b with _ | ⟨y,t⟩
    · norm_num [fluxInt01]
    · exact hc
    · simpa only [fluxInt01, abs_neg] using hc
    rw [fluxInt01]
    split
    · rw [abs_neg]
      exact ht _ _ _
    · exact ht _ _ _
  rw [j01, abs_div, abs_of_pos (by norm_num : (0:ℝ) < 10^52)]
  exact (div_le_iff₀ (by norm_num)).mpr (by exact_mod_cast h)

theorem s01_bound (i : ℤ) (a b : Atm) : |s01 i a b| ≤ 2 := by
  have h : |correction01 i a b| ≤ 2*10^78 := by
    unfold correction01
    dsimp only
    split_ifs
    · norm_num
    · exact bounded_get (by norm_num) check_skew _ _
    · rw [abs_neg]
      exact bounded_get (by norm_num) check_skew _ _
    · norm_num
  rw [s01, abs_div, abs_of_pos (by norm_num : (0:ℝ) < 10^78)]
  exact (div_le_iff₀ (by norm_num)).mpr (by exact_mod_cast h)

theorem joinB01_bound (s t : Fin 4) (d : ℤ) : |joinB01 s t d| ≤ 10^26 := by
  unfold joinB01
  split
  · exact bounded_get (by norm_num) check_join _ _
  · norm_num

def short01 (k : ℤ) (a : Atm) : Prop :=
  match a with
  | none => True
  | some p => -k ≤ p.1 ∧ p.1 ≤ k

theorem join01_bound (a b : Atm) (ha : short01 130 a) (hb : short01 130 b) :
    |join01 a b| ≤ 131 := by
  have h : |joinInt01 a b| ≤ 131*10^26 := by
    rcases a with _ | ⟨x,s⟩ <;> rcases b with _ | ⟨y,t⟩
    · norm_num [joinInt01]
    · simp only [short01] at hb
      rw [joinInt01, abs_le]
      norm_num [joinDen01]
      omega
    · simp only [short01] at ha
      rw [joinInt01, abs_le]
      norm_num [joinDen01]
      omega
    · simp only [short01] at ha hb
      have h' := abs_le.mp (joinB01_bound s t (y-x))
      rw [joinInt01, abs_le]
      norm_num [joinDen01] at h' ⊢
      omega
  rw [join01, abs_div, abs_of_pos (by norm_num [joinDen01] : (0:ℝ) < joinDen01)]
  apply (div_le_iff₀ (by norm_num [joinDen01])).mpr
  rw [show joinDen01 = (10:ℤ)^26 by decide, Int.cast_pow, Int.cast_ofNat]
  exact_mod_cast h

theorem occurs01 {i r : ℤ} {a : Atm} (hi : -16 ≤ i ∧ i ≤ 1)
    (hr : 80 ≤ r) (ha : short01 r a) (p : ℝ × Pt) (hp : p ∈ g01 i a) :
    short01 (r+21) (some p.2) := by
  have form : ∃ (j : Fin 101) (h : ℤ), -r ≤ h ∧ h ≤ r ∧
      raw01 i a = shiftRow01 h (shape01 j) := by
    rcases a with _ | ⟨x,s⟩
    · exact ⟨0,i,by omega,by omega,raw01_none i⟩
    change -r ≤ x ∧ x ≤ r at ha
    by_cases hl : x-i < -11
    · exact ⟨0,i,by omega,by omega,raw01_low i x s hl⟩
    by_cases hu : x-i ≤ 12
    · let k : Fin 24 := ⟨(x-i+11).toNat, by omega⟩
      have e : (k.val : ℤ)-11 = x-i := by unfold k; dsimp; omega
      refine ⟨shapeIndex01 k s,i,by omega,by omega,?_⟩
      rw [shape01_center, e, raw01_center i x s (by omega) hu]
    exact ⟨freeIndex01 s,x,ha.1,ha.2,by rw [shape01_free,raw01_free i x s (by omega)]⟩
  obtain ⟨j,h,hl,hu,e⟩ := form
  rw [g01, e, weights01, shiftRow01] at hp
  obtain ⟨z,hz,rfl⟩ := List.mem_map.mp hp
  obtain ⟨b,hb,rfl⟩ := List.mem_map.mp hz
  have h0 := shape01_support j b hb
  change -(r+21) ≤ h+b.2.1 ∧ h+b.2.1 ≤ r+21
  omega

end EdenForty.Packed
#print axioms EdenForty.Packed.occurs01
#print axioms EdenForty.Packed.s01_bound
