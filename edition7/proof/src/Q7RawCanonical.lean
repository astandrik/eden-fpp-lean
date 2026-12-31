import Q7RawCache
import Q7ClipEdge
import Q7ClipShift

/-! A canonical small jump table per mask. The reference level −15 is
free on the whole domain of the high output (absolute levels at least −2).
Moving the reference in that free range does not change the increment. -/
namespace EdenQuad.Raw
open Paid Finset
set_option autoImplicit false
set_option maxRecDepth 16000
set_option maxHeartbeats 2600000
set_option exponentiation.threshold 300000

def point (k : ℕ) : Pt := (((k/4 : ℕ):ℤ)-2,⟨k%4,by omega⟩)

def chargeA (m : ℕ) (x : ℤ) (s : Fin 4) (p : Pt) : ℤ :=
  4 * 10^26 * incInt01 ⟨-15,0⟩ ⟨0,m⟩ (some (x,s)) (some p)

def chargeE (m : ℕ) (x : ℤ) (s : Fin 4) (p : Pt) : ℤ :=
  edgeInt01 ⟨0,m⟩ (some (x,s)) (some p)

def narrow (n : ℕ) (f : ℕ → ℤ) :=
  ∑ k ∈ range n, f k * (2:ℤ)^(384*k)

def fieldE (m : ℕ) (x : ℤ) (s : Fin 4) (k : ℕ) : ℤ := chargeE m x s (point k)
def fieldA (m : ℕ) (x : ℤ) (s : Fin 4) (k : ℕ) : ℤ := chargeA m x s (point k)

def EndTable (m : ℕ) (c : Slice) : Prop :=
  ∀ (x : ℤ) (s : Fin 4), -29 ≤ x → x ≤ 30 →
    c (4*(x+29).toNat+s.val) = narrow 132 (fieldE m x s)

def StepTable (m : ℕ) (c : Slice) : Prop :=
  ∀ (x : ℤ) (s : Fin 4), -20 ≤ x → x ≤ 12 →
    c (4*(x+20).toNat+s.val) = narrow 60 (fieldA m x s)

theorem edgeInt_shift (z : ℤ) (i : Row) (a b : Atm) :
    edgeInt01 (Clip.shift z i) (shiftAtm01 z a) (shiftAtm01 z b) =
      edgeInt01 i a b := by
  have h := Clip.edge_shift z i a b
  rw [edge01_eq,edge01_eq] at h
  exact_mod_cast (div_left_inj' fd01_pos.ne').mp h

theorem incInt_high_right (i j : Row) (a : Atm) (p : Pt)
    (hi : i.h+12 < p.1) (hj : j.h+12 < p.1) :
    incInt01 i j a (some p) = 0 := by
  rw [incInt01,Clip.raw_high _ _ _ hj,Clip.raw_high _ _ _ hi,sub_self]

theorem point_range (k : ℕ) : -2 ≤ (point k).1 := by
  simp only [point]
  omega

theorem point_idx (p : Pt) (h : -2 ≤ p.1) : point (idx p.1 p.2) = p := by
  unfold point idx
  refine Prod.ext ?_ (Fin.ext ?_) <;> dsimp only <;> omega

theorem fieldA_zero {k : ℕ} (hk : 60 ≤ k) (m : ℕ) (x : ℤ) (s : Fin 4) :
    fieldA m x s k = 0 := by
  rw [fieldA,chargeA,incInt_high_right _ _ _ _
    (by simp only [point]; omega) (by simp only [point]; omega),mul_zero]

theorem fieldA_high {x : ℤ} (hx : 12 < x) (m : ℕ) (s : Fin 4) (k : ℕ) :
    fieldA m x s k = 0 := by
  rw [fieldA,chargeA,int_swap,incInt_high_right _ _ _ _
    (by simp only; omega) (by simp only; omega),mul_zero]

theorem below_join (p : Pt) (x : ℤ) (s : Fin 4) (hp : -2 ≤ p.1) (hx : x ≤ -20)
    (i : Row) (hi : i.h = 0 ∨ i.h = -15) :
    score01 (raw i (some p)) (fun t ↦ joinInt01 (some (x,s)) (some t)) =
      score01 (raw i (some p)) (fun t ↦ joinInt01 (some (-20,0)) (some t)) := by
  refine Join.score_eq _ _ _ ?_
  intro v hv
  have hm : -11 ≤ v.2.1 := by
    have hv' : ((v.1:ℝ)/den01,v.2) ∈ G i (some p) := List.mem_map.mpr ⟨v,hv,rfl⟩
    rcases hi with e|e
    · have z : i.h-2 ≤ v.2.1 := Clip.min_level i _ _ hv'
      omega
    · have z : p.1-9 ≤ v.2.1 := (Clip.high_level i _ _ (by omega) _ hv').1
      omega
  exact (Join.int_far x v.2.1 s v.2.2 (by omega)).trans
    (Join.int_far (-20) v.2.1 0 v.2.2 (by omega)).symm

theorem fieldA_low {x : ℤ} (hx : x ≤ -20) (m : ℕ) (s : Fin 4) (k : ℕ) :
    fieldA m x s k = fieldA m (-20) 0 k := by
  simp only [fieldA,chargeA,incInt01]
  rw [below_join _ x s (point_range k) hx _ (Or.inl rfl),
      below_join _ x s (point_range k) hx _ (Or.inr rfl)]

theorem end_eq {m : ℕ} {E : Slice} (table : EndTable m E)
    (x : ℤ) (s : Fin 4) (lo : -29 ≤ x) :
    endLine E x s = narrow 132 (fieldE m x s) := by
  unfold endLine
  split
  · exact table _ _ lo (by omega)
  · symm
    apply sum_eq_zero
    intro k _
    rw [fieldE,chargeE,Clip.edgeInt_first_high _ _ _ _ (by simp only; omega),zero_mul]

theorem adjust_eq {m : ℕ} {A : Slice} (table : StepTable m A)
    (x : ℤ) (s : Fin 4) :
    adjustment A x s = narrow 60 (fieldA m x s) := by
  unfold adjustment
  split_ifs with l r
  · have e : fieldA m x s = fieldA m (-20) 0 := funext (fieldA_low l.le m s)
    rw [e]
    exact table (-20) 0 le_rfl (by decide)
  · exact table _ _ (by omega) (by omega)
  · symm
    apply sum_eq_zero
    intro k _
    rw [fieldA_high (by omega),zero_mul]

theorem chargeE_bound (m : ℕ) {x : ℤ} (s : Fin 4)
    (hx : -80 ≤ x ∧ x ≤ 80) {k : ℕ} (hk : k < 132) :
    |fieldE m x s k| ≤ 532 * fd01 := by
  have h := edge_bound01 ⟨0,m⟩ (some (x,s)) (some (point k))
    (by simp) (by simp only [short01]; omega) (by simp only [short01,point]; omega)
  rw [edge01_eq,abs_div,abs_of_pos fd01_pos,div_le_iff₀ fd01_pos] at h
  exact_mod_cast h

theorem chargeA_bound (m : ℕ) {x : ℤ} (s : Fin 4)
    (hx : -80 ≤ x ∧ x ≤ 80) {k : ℕ} (hk : k < 132) :
    |fieldA m x s k| ≤ 1048 * fd01 := by
  have h := inc_bound01 ⟨-15,0⟩ ⟨0,m⟩ (some (x,s)) (some (point k))
    (by norm_num) (by simp) (by simp only [short01]; omega) (by simp only [short01,point]; omega)
  have e : |(fieldA m x s k:ℝ)| ≤ 1048 * fd01 := by
    have p := mul_le_mul_of_nonneg_right h fd01_pos.le
    rw [← abs_of_pos fd01_pos,← abs_mul,inc_fd01] at p
    simp only [fieldA,chargeA,Int.cast_mul,Int.cast_pow,Int.cast_ofNat,abs_mul] at *
    rw [abs_of_pos fd01_pos] at p
    norm_num at p ⊢
    linarith only [p]
  exact_mod_cast e

end EdenQuad.Raw
#print axioms EdenQuad.Raw.chargeE_bound
#print axioms EdenQuad.Raw.chargeA_bound
#print axioms EdenQuad.Raw.adjust_eq
#print axioms EdenQuad.Raw.end_eq
