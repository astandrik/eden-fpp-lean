import Q7LagWord
import Q7GainCode
import Q7TJoinTail

/-! Displacements in [−16,H+2] are checked in a single integer with 448 bits
per displacement. The signed envelope vanishes outside [6,H]. -/
namespace EdenQuad.Propagate
open Paid Gain LagWord
set_option autoImplicit false
set_option maxRecDepth 70000
set_option maxHeartbeats 29000000
set_option exponentiation.threshold 750000

abbrev Tape := Fin 4 → ℕ
def radius (t : ℕ) : ℕ := 12+9*t
def limit (t : ℕ) : ℕ := radius t + 19
def discount (t : ℕ) : ℕ := t+1+radius t+18
def money : ℤ := 10^60
def bias : ℤ := 2^208

def slot (e : Tape) (k : ℕ) (s : Fin 4) : ℤ := digit (e s) k - bias

def val (e : Tape) (p : Pt) : ℤ :=
  if -32 ≤ p.1 ∧ p.1 ≤ 527 then slot e (p.1+32).toNat p.2 else 0

def Safe (t : ℕ) (e : Tape) : Prop :=
  ∀ s : Fin 4, ∀ k : Fin 560,
    |slot e k.val s| ≤ bias ∧ ((k.val<38 ∨ radius t+32 < k.val) → slot e k.val s = 0)

theorem safe_value {e : Tape} {t : ℕ} (h : Safe t e) (p : Pt) :
    |val e p| ≤ bias ∧ ((p.1<6 ∨ (radius t:ℤ) < p.1) → val e p = 0) := by
  unfold val
  split
  next hi =>
    have k := h p.2 ⟨(p.1+32).toNat,by omega⟩
    exact ⟨k.1,fun lo ↦ k.2 (by dsimp;omega)⟩
  · exact ⟨by decide,fun _ ↦ rfl⟩

def block (n : ℕ) (e : Tape) (p : Pt) : ℤ :=
  (slice (e p.2) (16+p.1).toNat n:ℤ) - bias * repeated n

theorem block_eq {n : ℕ} (e : Tape) (p : Pt) (lo : -16 ≤ p.1)
    (hi : (n:ℤ)+p.1 ≤ 544) :
    block n e p = series n (fun k ↦ val e ((k:ℤ)-16+p.1,p.2)) := by
  rw [block,slice_series,← LagWord.const,← minus]
  unfold series
  refine Finset.sum_congr rfl ?_
  intro k hk
  have := Finset.mem_range.mp hk
  simp only [val,slot]
  rw [if_pos (by omega)]
  rw [show ((k:ℤ)-16+p.1+32).toNat=(16+p.1).toNat+k by omega]

def Bound (c : ℤ) (t : ℕ) : Prop :=
  0 ≤ c ∧ c * 2^60 * 50000 * 200^(discount t) ≤ money * 193^(discount t) ∧ c ≤ money

def cut (u : Msk) (p : Pt) (c : ℤ) := c * (Gain.gain u p:ℤ)

def net (a b : Tape) (c : ℤ) (u : Msk) (p : Pt) (k : ℕ) :=
  (den01:ℤ) * (val b ((k:ℤ)-16+p.1,p.2) + cut u p c) -
    score01 (table01 u (some p)) (fun q ↦ val a ((k:ℤ)-16+q.1,q.2))

def test (t : ℕ) (a b : Tape) (c : ℤ) (u : Msk) (p : Pt) : Bool :=
  let n := limit t
  good n ((den01:ℤ) * (block n b p + cut u p c * repeated n) -
    score01 (table01 u (some p)) (block n a))

theorem row_cap (f : Pt → ℤ) (r : Row01) (hf : ∀ p, |f p| ≤ bias) :
    |score01 r f| ≤ mass01 r * bias := by
  induction r with
  | nil => simp [score01,mass01]
  | cons p r ih =>
    rw [score01,show mass01 (p::r) = (p.1:ℤ) + mass01 r by simp [mass01,score01],add_mul]
    apply (abs_add_le _ _).trans
    refine add_le_add ?_ ih
    rw [abs_mul,abs_of_nonneg (Int.natCast_nonneg _)]
    exact mul_le_mul_of_nonneg_left (hf _) (Int.natCast_nonneg _)

theorem gain_cap (u : Msk) (p : Pt) (hl : -12 ≤ p.1) (hh : p.1 ≤ 13) :
    Gain.gain u p ≤ 2^60 := by
  rcases p with ⟨x,s⟩
  change -12 ≤ x at hl
  change x ≤ 13 at hh
  let k : Fin 26 := ⟨(x+12).toNat,by omega⟩
  have z : (k.val:ℤ)-12 = x := by dsimp [k];omega
  simpa only [z] using gain_bound u k s

theorem safe_net {t u0 : ℕ} {a b : Tape} {c : ℤ} (sa : Safe t a) (sb : Safe u0 b)
    (bound : Bound c t) (u : Msk) (p : Pt) (hl : -12 ≤ p.1) (hh : p.1 ≤ 13)
    (k : ℕ) : |net a b c u p k| < (2:ℤ)^447 := by
  have n := row_cap (fun q : Pt ↦ val a ((k:ℤ)-16+q.1,q.2)) (table01 u (some p))
    (fun _ ↦ (safe_value sa _).1)
  rw [(table01_safe u _).1] at n
  have g : (Gain.gain u p:ℤ) ≤ 2^60 := by exact_mod_cast gain_cap u p hl hh
  have hc : |cut u p c| ≤ money * 2^60 := by
    rw [cut,abs_mul,abs_of_nonneg bound.1,abs_of_nonneg (Int.natCast_nonneg _)]
    exact mul_le_mul bound.2.2 g (Int.natCast_nonneg _) (by decide)
  unfold net
  apply (abs_sub _ _).trans_lt
  refine lt_of_le_of_lt (add_le_add ?_ n)
    (show (den01:ℤ)*(bias+money*2^60) + (den01:ℤ)*bias < (2:ℤ)^447 by decide +kernel)
  rw [abs_mul,abs_of_nonneg (Int.natCast_nonneg _)]
  exact mul_le_mul_of_nonneg_left ((abs_add_le _ _).trans (add_le_add
    (safe_value sb _).1 hc)) (Int.natCast_nonneg _)

theorem decoded {t u0 : ℕ} {a b : Tape} {c : ℤ} (ht : t < 55)
    (sa : Safe t a) (sb : Safe u0 b) (bound : Bound c t)
    (u : Msk) (p : Pt) (hl : -12 ≤ p.1) (hh : p.1 ≤ 13)
    (passed : test t a b c u p = true) :
    ∀ k < limit t, 0 ≤ net a b c u p k := by
  have len : limit t ≤ 517 := by unfold limit radius;omega
  have h : series (limit t) (net a b c u p) =
      (den01:ℤ) * (block (limit t) b p + cut u p c * repeated (limit t)) -
       score01 (table01 u (some p)) (block (limit t) a) := by
    unfold net
    rw [minus, LagWord.scale,plus,LagWord.const, action,
        block_eq b p (by omega) (by omega)]
    congr 1
    refine Join.score_eq _ _ _ ?_
    intro q hq
    have h0 := Join.span u p.1 p.2 q hq
    exact (block_eq a q.2 (by omega) (by omega)).symm
  exact series_nonneg _ (fun i _ ↦ safe_net sa sb bound u p hl hh i) (by rw [h]; exact passed)

end EdenQuad.Propagate
#print axioms EdenQuad.Propagate.safe_net
#print axioms EdenQuad.Propagate.decoded
