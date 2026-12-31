import PortRow7
import PortMass7
import PortMix7
import SevenGeometry7
import CurrentRadius7

/-! Replacing only the twelve currents of the signed grid. The direct
test has the same geometry and integer weights as the upper certificate. -/
namespace Port7
open Signed1329 Arithmetic1329 Box7 Finset
set_option autoImplicit false
set_option maxHeartbeats 5500000
set_option maxRecDepth 60000

def matrix (x : Change) (d u v i j : ℕ) : ℤ :=
  sideAt (axial x) (edge x) u v d (inc i) (orig i) (inc j) +
  sideAt (axial x) (edge x) v u (-(d:ℤ)) (inc j) (orig j) (inc i)

def bill (x : Change) (d u v l r : ℕ) : ℤ :=
  ∑ i ∈ range (nx d), weight d l i *
    ∑ j ∈ range (nx 0), matrix x d u v i j * weight 0 r j

def Tests (x : Change) : Prop :=
  ∀ d u v : ℕ, d < 21 → u < 11 → v < 11 → (d = 0 → u ≤ v) →
    ∀ l r : ℕ, 13 ≤ l → 13 ≤ r → admissible d l → admissible 0 r →
    allowed d u v l r → 0 ≤ bill x d u v l r

def speedNumber (x : Change) : ℤ :=
  (tot (span 1 8) fun k => k * seqVal (axial x) k) +
  (tot (span 1 4) fun k => k * seqVal (edge x) k)

theorem speed_value (x : Change) :
    speedNumber x = 244709030338783178 + gain x := by
  change 0 + 1 * ((172380239453896256:ℤ) + x.x1) +
    2 * (14569328959996136 + x.x2) + 3 * (12832541078075352 + x.x3) +
    4 * (2200348089911276 + x.x4) + 5 * (-1098463619842476 + x.x5) +
    6 * (503199972612339 + x.x6) + 7 * (-201982943906108 + x.x7) +
    8 * (-26707328783962 + x.x8) +
    (0 + 1 * (61006774790 + x.x9) + 2 * (220663240573 + x.x10) +
    3 * (-901762511864 + x.x11) + 4 * (-1505543386014 + x.x12)) = _
  simp only [gain,evaluate,price]
  omega

theorem selected : axial revised = shifts ∧ edge revised = pp := by decide +kernel

theorem actual_number : speedNumber revised = numerator + ppNumerator := by
  rw [speedNumber,selected.1,selected.2]
  rfl

theorem actual_matrix (d u v i j : ℕ) :
    matrix revised d u v i j = cBase d u v i j := by
  rw [matrix,selected.1,selected.2,original_side,original_side]
  rfl

theorem pooled (x : Change) (d u v l r : ℕ) :
    bill x d u v l r =
      sideAt (axial x) (edge x) u v d
        (mix (nx d) (weight d l) inc) (mix (nx d) (weight d l) orig)
        (mix (nx 0) (weight 0 r) inc) +
      sideAt (axial x) (edge x) v u (-(d:ℤ))
        (mix (nx 0) (weight 0 r) inc) (mix (nx 0) (weight 0 r) orig)
        (mix (nx d) (weight d l) inc) := by
  rw [weighted,weighted]
  simp only [bill,matrix,add_mul,sum_add_distrib,mul_add]
  apply congrArg (_ + ·)
  simp only [mul_sum]
  rw [sum_comm]
  exact sum_congr rfl fun j _ => sum_congr rfl fun i _ => by ring

theorem compression (x : Change) (d u v l r : ℕ) (left : exactWindow d l) (right : exactWindow 0 r) :
    bill x d u v l r = factor^2 * priceAt d u v l r x := by
  rw [pooled,mix_inc _ _ left,mix_inc _ _ right,mix_orig _ _ left,mix_orig _ _ right,
    scaled,scaled,priceAt,contact,compact_eq,compact_eq,mul_add]

def windowTest (d n : ℕ) : Bool :=
  decide (n ≠ 0) && (List.range 78).all fun k =>
    (decide (0 ≤ location n k) && decide (slot n k < nx d)) || decide (atomMass n k = 0)

theorem support {d n : ℕ} (h : windowTest d n = true) : exactWindow d n := by
  simp only [windowTest,Bool.and_eq_true,decide_eq_true_eq,List.all_eq_true,
    List.mem_range,Bool.or_eq_true] at h
  exact ⟨h.1,fun k hk hp => (h.2 k hk).resolve_right hp⟩

theorem necessary (x : Change) {d u v l r : ℕ} {B : ℤ} {row : Box7.Row}
    (xok : Tests x) (hd : d < 21) (hu : u < 11) (hv : v < 11) (ord : d = 0 → u ≤ v)
    (lb : 13 ≤ l) (rb : 13 ≤ r) (la : admissible d l) (ra : admissible 0 r)
    (pass : allowed d u v l r)
    (left : windowTest d l = true) (right : windowTest 0 r = true)
    (scale : 0 < B) (eq : priceAt d u v l r x = B * evaluate row x) :
    0 ≤ evaluate row x := by
  have h := xok d u v hd hu hv ord l r lb rb la ra pass
  rw [compression _ _ _ _ _ _ (support left) (support right),eq,← mul_assoc] at h
  have positive : 0 < factor^2 * B := mul_pos (by decide +kernel) scale
  exact nonneg_of_mul_nonneg_right h positive

#check Tests
#print axioms selected
#print axioms actual_number
#print axioms actual_matrix
#print axioms speed_value
#print axioms pooled
#print axioms compression
#print axioms support
#print axioms necessary
end Port7
