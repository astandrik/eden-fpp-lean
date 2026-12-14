import BandScalar

/-! The two nonnegative packed sides have the same total coefficient.
Subtracting the common offset yields the signed base inequality. -/
namespace EdenBands
open EdenBaseFast Wide

variable {n x i k a G F C P U active : Nat}

theorem triple_lane {x y z u : Nat} (hx : Mass n x u) (hy : Small n y)
    (hz : Small n z) (hu : u ≤ 270) (hi : i < n) :
    lane (x+y+z) i = lane x i + lane y i + lane z i := by
  rw [mass_lane (mass_add hx (unit_mass hy) (by omega)) (unit_mass hz) (by omega) hi,
    mass_lane hx (unit_mass hy) (by omega) hi]

theorem triple_fits {x y z u : Nat} (hx : Mass n x u) (hy : Small n y)
    (hz : Small n z) (hu : u ≤ 270) : fits n (x+y+z) = true := by
  apply (fits_iff ..).mpr
  intro i hi
  have b : lane (x+y+z) i ≤ (u+1+1)*2^47 :=
    mass_add (mass_add hx (unit_mass hy) (by omega)) (unit_mass hz) (by omega) _ hi
  omega

theorem scalar_mul {m : Nat} (hx : Small n x) (hm : m ≤ 270) (hi : i < n) :
    lane (m*x) i = m*lane x i := by
  apply lane_mul _ hi
  intro j hj
  have h := Nat.mul_le_mul hm (hx j hj).le
  exact Nat.lt_of_le_of_lt h (by decide)

theorem scalar_mass {m : Nat} (hx : Small n x) (hm : m ≤ 270) : Mass n (m*x) m := by
  intro i hi
  rw [scalar_mul hx hm hi]
  exact Nat.mul_le_mul_left _ (hx i hi).le

theorem unmask {x y m : Nat} (hx : fits n x = true) (hy : fits n y = true)
    (ht : leAll n (x &&& m) y = true) (hi : i < n) (hm : lane m i = 2^80 - 1) :
    lane x i ≤ lane y i := by
  have small : fits n (x &&& m) = true := by
    apply (fits_iff ..).mpr
    intro j hj
    rw [lane_and]
    exact Nat.lt_of_le_of_lt Nat.and_le_left ((fits_iff ..).mp hx j hj)
  have := leAll_sound small hy ht i hi
  rwa [lane_and, hm, Nat.and_two_pow_sub_one_of_lt_two_pow (lane_lt ..)] at this

theorem check_sound (hk : k < 5) (ha : a < prefixes k) (hi : i < size k)
    (hg : Small (count k) G) (hf : Small (count k) F) (hc : Small (count k) C)
    (hp : Small (count k) P) (hu : Small (count k) U)
    (hm : lane active i = 2^80-1)
    {r : Nat → Nat} (ok : ∀ j < 6+k, LeaderOK k a G j (r j) i)
    (ht : leAll (size k) (left k a G F P r &&& active) (right k a G C U) = true) :
    let n := index k a i
    sumRows (price G) k n (lifted k n) (price G k n) (6+k) +
      price F k n - price C k n + price P k n ≤ price U k n := by
  have hw : 6+k ≤ 10 := by omega
  have m : multiplicity k ≤ 270 := mass_limit k hw
  have v := source_small hg ha
  have f := source_small hf ha
  have c := source_small hc ha
  have p := source_small hp ha
  have u := source_small hu ha
  have base := scalar_mass v m
  have body : Mass (size k) (total k a G r (6+k)) (multiplicity k) := total_mass hg ha r hw
  have h := unmask (triple_fits body f p m) (triple_fits base c u m) ht hi hm
  rw [triple_lane body f p m hi, triple_lane base c u m hi, scalar_mul v m hi,
    at_source F a hi, at_source G a hi, at_source P a hi, at_source C a hi, at_source U a hi] at h
  have hz : ((lane (total k a G r (6+k)) i + lane F (index k a i) +
      lane P (index k a i) : Nat) : Int) ≤
      ((multiplicity k * lane G (index k a i) + lane C (index k a i) +
        lane U (index k a i) : Nat) : Int) := Int.ofNat_le.mpr h
  simp only [Int.natCast_add, Int.natCast_mul, total_exact hg ha hi hw ok, multiplicity] at hz
  dsimp only [price] at hz ⊢
  omega

end EdenBands
