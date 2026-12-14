import ReadRows

/-! Full-size symmetry checks split by the most significant digit. The two
signed sides are independently bounded before summing the packed values. -/
namespace EdenReads

def fits47 (n x : Nat) :=
  Wide.fits n x && Wide.leAll n x (Wide.splat n (2^47-1))

theorem below47 {n x i : Nat} (ok : fits47 n x = true) (hi : i < n) :
    Wide.lane x i < 2^47 := by
  rw [fits47,Bool.and_eq_true] at ok
  have fit : Wide.fits n (Wide.splat n (2^47-1)) = true := by
    refine (Wide.fits_iff ..).mpr ?_
    intro j hj
    rw [Wide.lane_splat (by decide) hj]
    decide
  have h := Wide.leAll_sound ok.1 fit ok.2 i hi
  rw [Wide.lane_splat (by decide) hi] at h
  omega

def rowEven (B w x a : Nat) :=
  oppRow B w x a == subRow B w x a

def rowOdd (B w x a : Nat) :=
  let n := B^(w+1)
  let y := oppRow B w x a
  let z := subRow B w x a
  fits47 n y && fits47 n z && (y + z == Wide.splat n (2^47))

theorem rowOdd_sound {B w p x a i : Nat}
    (mid : midCheck B w p = true) (ha : a < B) (ok : rowOdd B w x a = true)
    (hi : i < B^(w+1)) :
    Wide.lane x (revDigits B (w+2) (B^(w+1)*a+i)) + Wide.lane x (B^(w+1)*a+i) = 2^47 ∧
    Wide.lane x (revDigits B (w+2) (B^(w+1)*a+i)) < 2^47 ∧
      Wide.lane x (B^(w+1)*a+i) < 2^47 := by
  simp only [rowOdd,Bool.and_eq_true,beq_iff_eq] at ok
  rw [← oppRow_lane mid ha hi,← subRow_lane hi]
  refine ⟨?_,below47 ok.1.1 hi,below47 ok.1.2 hi⟩
  have safe (j : Nat) (hj : j < B^(w+1)) :
      Wide.lane (oppRow B w x a) j + Wide.lane (subRow B w x a) j < 2^80 := by
    have := below47 ok.1.1 hj
    have := below47 ok.1.2 hj
    omega
  rw [← Wide.lane_add safe hi,ok.2,Wide.lane_splat (by decide) hi]

def EvenAt (k x : Nat) := ∀ i < EdenBaseFast.count k,
  Wide.lane x (EdenLowWire.mirror k i) = Wide.lane x i
def OddAt (k x : Nat) := ∀ i < EdenBaseFast.count k,
  Wide.lane x (EdenLowWire.mirror k i) + Wide.lane x i = 2^47
def OddSafe (k x : Nat) := ∀ i < EdenBaseFast.count k,
  Wide.lane x (EdenLowWire.mirror k i) + Wide.lane x i = 2^47 ∧
  Wide.lane x (EdenLowWire.mirror k i) < 2^47 ∧ Wide.lane x i < 2^47

abbrev base (k : Nat) := EdenBaseFast.cut k+1

private theorem cells {k i : Nat} (hi : i < EdenBaseFast.count k) :
    i / base k^(4+k+1) < base k := by
  have hB : 0 < base k := Nat.succ_pos _
  apply (Nat.div_lt_iff_lt_mul (Nat.pow_pos hB)).mpr
  rw [← Nat.pow_succ',show (4+k+1).succ = 6+k by omega]
  exact hi

theorem even_of_rows {k p x : Nat} (mid : midCheck (base k) (4+k) p = true)
    (rows : ∀ a < base k, rowEven (base k) (4+k) x a = true) : EvenAt k x := by
  intro i hi
  let n := base k^(4+k+1)
  have m : i%n < n := Nat.mod_lt _ (Nat.pow_pos (Nat.succ_pos _))
  have a := cells hi
  have eq := oppRow_lane (x := x) mid a m
  rw [eq_of_beq (rows _ a),subRow_lane m, Nat.div_add_mod,show 4+k+2 = 6+k by omega] at eq
  rw [mirror_eq hi]
  exact eq.symm

theorem odd_of_rows {k p x : Nat} (mid : midCheck (base k) (4+k) p = true)
    (rows : ∀ a < base k, rowOdd (base k) (4+k) x a = true) : OddSafe k x := by
  intro i hi
  let n := base k^(4+k+1)
  have m : i%n < n := Nat.mod_lt _ (Nat.pow_pos (Nat.succ_pos _))
  have eq := rowOdd_sound mid (cells hi) (rows _ (cells hi)) m
  rw [Nat.div_add_mod,show 4+k+2 = 6+k by omega] at eq
  rw [mirror_eq hi]
  exact eq

theorem odd_safe {k x : Nat} (h : OddSafe k x) : OddAt k x :=
  fun i hi ↦ (h i hi).1

end EdenReads
#check EdenReads.even_of_rows
#check EdenReads.odd_of_rows
#print axioms EdenReads.even_of_rows
#print axioms EdenReads.odd_of_rows
