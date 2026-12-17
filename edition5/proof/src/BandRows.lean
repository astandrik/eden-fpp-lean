import BandWord
import PriceSpread16

/-! The common band is addressed in the maximal grid, never in a smaller
plane's local coordinates. Includes the 36 possible zero-padding rows. -/
namespace EdenForty.Packed.Band
open EdenPrice
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 60000

def cRow (t : ℕ) : Triple := select01 centerRows16 t
def rRow (t : ℕ) : Triple := select01 deltaRows16 t
def index (d i : ℕ) : ℕ := 3*(16-d)+i

def condition (t : ℕ) : Bool :=
  admitted (cRow t) (rRow t) &&
    (if t < 36 then inTriple01 zeroTriple01 (cRow t) (rRow t) else true)

def Prepared : Prop := ∀ t < 447, condition t = true

def rowTest (d i : ℕ) (z : ℤ) : Bool :=
  test (cRow (index d i)) (rRow (index d i)) z

def Row (d i : ℕ) : Prop :=
  ∃ z : ℤ, target d i ≡ z [ZMOD radix^399] ∧ rowTest d i z = true

def Range (P : ℕ → Prop) (lo hi : ℕ) : Prop :=
  ∀ i, lo ≤ i → i < hi → P i

theorem join {P : ℕ → Prop} {a b c : ℕ}
    (left : Range P a b) (right : Range P b c) : Range P a c := by
  intro i lo hi
  rcases lt_or_ge i b with q | q
  · exact left i lo q
  · exact right i q hi

theorem finish {P : ℕ → Prop} {n : ℕ} (checked : Range P 0 n) :
    ∀ i < n, P i := fun i hi ↦ checked i (Nat.zero_le i) hi

def sharedCheck (start n : ℕ) : Bool :=
  (List.range' start n).all condition

theorem shared_sound {start n : ℕ} (ok : sharedCheck start n = true) :
    Range (fun t ↦ condition t = true) start (start+n) := by
  intro i lo hi
  exact List.all_eq_true.mp ok i (by simpa using And.intro lo hi)

def block (d : ℕ) (f : ℕ → ℤ) (start n : ℕ) : Bool :=
  (List.range' start n).all fun i ↦ rowTest d i (f i)

theorem block_sound {d start n : ℕ} {f : ℕ → ℤ}
    (rep : ∀ i, target d i ≡ f i [ZMOD radix^399])
    (ok : block d f start n = true) : Range (Row d) start (start+n) := by
  intro i lo hi
  exact ⟨f i, rep i, List.all_eq_true.mp ok i (by simpa using And.intro lo hi)⟩

def coeff (d i j : ℕ) : ℤ :=
  pick d i (cRow (index d i)) (rRow (index d i)) j

theorem inside (d i : ℕ) (hd : d ≤ 16) (hi : i < 3*(133+d))
    (ready : Prepared) (ok : Row d i) (j : ℕ) (hj : j < 399) :
    RoundOK (matrixZ01 d i j) (coeff d i j) ∧
    |2*coeff d i j - center16 (index d i) j| ≤ delta16 (index d i) j := by
  have valid := ready (index d i) (by unfold index; omega)
  rw [condition, Bool.and_eq_true] at valid
  obtain ⟨z,rep,tested⟩ := ok
  exact test_sound d i (cRow (index d i)) (rRow (index d i)) z hd hi
    valid.1 rep tested j hj

theorem contract (d : ℕ) (lo : 4 ≤ d) (hd : d ≤ 16) (ready : Prepared)
    (complete : ∀ i < 3*(133+d), Row d i) :
    Encloses01 d (coeff d) ∧ InSpread01 d 16 (coeff d) center16 delta16 := by
  constructor
  · intro i hi j hj
    exact (inside d i hd hi ready (complete i hi) j hj).1
  · intro t ht j hj
    unfold padZ01
    by_cases zero : t < 3*(16-d)
    · rw [if_pos zero]
      have valid := ready t (by omega)
      rw [condition, Bool.and_eq_true, if_pos (show t<36 by omega)] at valid
      exact pad_sound (cRow t) (rRow t) valid.1 valid.2 j hj
    · rw [if_neg zero]
      have width : t - 3*(16-d) < 3*(133+d) := by omega
      have est := (inside d _ hd width ready (complete _ width) j hj).2
      rw [show index d (t-3*(16-d)) = t by unfold index;omega] at est
      exact est

end EdenForty.Packed.Band
#print axioms EdenForty.Packed.Band.shared_sound
#print axioms EdenForty.Packed.Band.block_sound
#print axioms EdenForty.Packed.Band.contract
