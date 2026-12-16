import PriceConvolve
import SmallDecode

/-! Lane-wise absolute value using signed biased digits in 256-bit slots. -/
namespace EdenPrice.Lanes
open EdenFitted
set_option autoImplicit false
set_option maxHeartbeats 180000
set_option maxRecDepth 12000

def bits (n : ℕ) : ℕ := (FittedInt.repeated n).toNat
def biased (n : ℕ) (x : ℤ) : ℕ := (x+((bits n <<< 254 : ℕ) : ℤ)).toNat
def flags (n : ℕ) (v : ℕ) : ℕ := (v >>> 254) &&& bits n
def positive (n : ℕ) (v : ℕ) : ℤ :=
  ((v &&& (flags n v * (2^256-1)) : ℕ) : ℤ) - ((flags n v <<< 254 : ℕ) : ℤ)
def absPacket (n : ℕ) (x : ℤ) : ℤ := 2 * positive n (biased n x) - x

theorem bit_head (n : ℕ) : bits (n+1) = 1 + 2^256*bits n := by
  simp only [bits,repeated01,Int.toNat_natCast,copies01_head]

theorem flags_head (n u v : ℕ) (hu : u < 2^256) :
    flags (n+1) (u+2^256*v) = (u/2^254)%2 + 2^256 * flags n v := by
  have top : (u+2^256*v)/2^256 = v := by
    rw [Nat.add_mul_div_left _ _ (by decide),Nat.div_eq_of_lt hu,zero_add]
  have high : ((u+2^256*v)/2^254)/2^256 = v/2^254 := by
    rw [Nat.div_div_eq_div_mul,Nat.mul_comm (2^254 : ℕ), ← Nat.div_div_eq_div_mul,top]
  have low : (((u+2^256*v)/2^254)%2^256)%2 = (u/2^254)%2 := by
    rw [Nat.mod_mod_of_dvd _ (by decide : (2:ℕ) ∣ 2^256)]
    rw [show (2:ℕ)^256 = 2^254*4 by decide, Nat.mul_assoc,
      Nat.add_mul_div_left _ _ (by decide)]
    rw [show 4*v = 2*(2*v) by ring, Nat.add_mul_mod_self_left]
  unfold flags
  rw [bit_head,Nat.shiftRight_eq_div_pow,Nat.shiftRight_eq_div_pow]
  have f := Nat.mod_add_div (((u+2^256*v)/2^254) &&& (1+2^256*bits n)) (2^256)
  rw [Nat.and_mod_two_pow,Nat.and_div_two_pow,high,
      Nat.add_mul_mod_self_left,Nat.add_mul_div_left _ _ (by decide),
      Nat.mod_eq_of_lt (show 1 < (2:ℕ)^256 by decide),
      Nat.div_eq_of_lt (show 1 < (2:ℕ)^256 by decide),zero_add,Nat.and_one_is_mod,low] at f
  exact f.symm

theorem and_head (x y u v : ℕ) (hx : x < 2^256) (hy : y < 2^256) :
    (x+2^256*u) &&& (y+2^256*v) = (x &&& y) + 2^256*(u &&& v) := by
  have h := Nat.mod_add_div ((x+2^256*u) &&& (y+2^256*v)) (2^256)
  rw [Nat.and_mod_two_pow,Nat.and_div_two_pow,Nat.add_mul_mod_self_left,
      Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hx,Nat.mod_eq_of_lt hy,
      Nat.add_mul_div_left _ _ (by decide),Nat.add_mul_div_left _ _ (by decide),
      Nat.div_eq_of_lt hx,Nat.div_eq_of_lt hy,zero_add,zero_add] at h
  exact h.symm

theorem positive_head (n u v : ℕ) (hu : u < 2^255) :
    positive (n+1) (u+2^256*v) =
    max ((u:ℤ)-2^254) 0 + (2:ℤ)^256 * positive n v := by
  have low : u<2^256 := by omega
  have k : (u/2^254)%2 * (2^256-1) < (2:ℕ)^256 := by
    rcases Nat.mod_two_eq_zero_or_one (u/2^254) with z|o
    · rw [z]; decide
    · rw [o]; decide
  have mask :
      flags (n+1) (u+2^256*v) * (2^256-1) =
      (u/2^254)%2 * (2^256-1) + 2^256*(flags n v*(2^256-1)) := by
    rw [flags_head n u v low,add_mul,mul_assoc]
  unfold positive
  rw [mask,and_head _ _ _ _ low k,flags_head n u v low]
  by_cases lt : u<2^254
  · rw [Nat.div_eq_of_lt lt, Nat.zero_mod, zero_mul, Nat.and_zero,
        max_eq_right (show (u:ℤ)-2^254 ≤ 0 by omega)]
    simp only [Nat.shiftLeft_eq,Nat.cast_add,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,
      Nat.cast_zero]
    ring
  · rw [show (u/2^254)%2=1 by omega,one_mul,Nat.and_two_pow_sub_one_of_lt_two_pow low,
        max_eq_left (show 0 ≤ (u:ℤ)-2^254 by omega)]
    simp only [Nat.shiftLeft_eq,Nat.cast_add,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,Nat.cast_one]
    ring

theorem bias_nonneg (n : ℕ) (f : ℕ → ℤ) (hf : ∀ t<n, |f t| < (2:ℤ)^254) :
    0 ≤ series n f + ((bits n <<< 254 : ℕ) : ℤ) := by
  have hv : ((bits n <<< 254 : ℕ) : ℤ) = FittedInt.repeated n * (2:ℤ)^254 := by
    simp [Nat.shiftLeft_eq,bits,repeated01]
  rw [hv,repeated_series]
  unfold series
  rw [Finset.sum_mul,← Finset.sum_add_distrib]
  refine Finset.sum_nonneg fun i hi ↦ ?_
  have h := abs_lt.mp (hf i (Finset.mem_range.mp hi))
  rw [one_mul,mul_comm _ ((2:ℤ)^254),← add_mul]
  exact mul_nonneg (by omega) (by positivity)

theorem biased_head (n : ℕ) (f : ℕ → ℤ) (hf : ∀ t<n+1, |f t| < (2:ℤ)^254) :
    biased (n+1) (series (n+1) f) =
    (f 0 + (2:ℤ)^254).toNat + 2^256 * biased n (series n (fun i ↦ f (i+1))) := by
  let g := fun i ↦ f (i+1)
  have hg : ∀ t<n, |g t| < (2:ℤ)^254 := fun t ht ↦ hf (t+1) (by omega)
  have x := abs_lt.mp (hf 0 (by omega))
  have h0 : 0 ≤ f 0 + (2:ℤ)^254 := by omega
  have htail := bias_nonneg n g hg
  have e : series (n+1) f + ((bits (n+1) <<< 254 : ℕ) : ℤ) =
      f 0+(2:ℤ)^254 + (2:ℤ)^256*(series n g + ((bits n <<< 254 : ℕ) : ℤ)) := by
    rw [bit_head]
    change packet01 256 (n+1) f + _ = _ + _ * (packet01 256 n g + _)
    rw [packet01_head]
    simp only [g,Nat.shiftLeft_eq,Nat.cast_add,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,
      Nat.cast_one]
    ring
  unfold biased
  rw [e,Int.toNat_add h0 (mul_nonneg (by decide) htail),Int.toNat_mul (by decide) htail]
  rfl

theorem abs_series (n : ℕ) (f : ℕ → ℤ) (hf : ∀ t<n, |f t| < (2:ℤ)^254) :
    absPacket n (series n f) = series n (fun i ↦ |f i|) := by
  induction n generalizing f with
  | zero =>
    have hz (v : ℕ → ℤ) : series 0 v = 0 := by simp [series]
    rw [hz,hz]
    decide +kernel
  | succ n ih =>
    let g := fun i ↦ f (i+1)
    have h := ih g (fun i hi ↦ hf (i+1) (by omega))
    have h0 := abs_lt.mp (hf 0 (by omega))
    have low : (f 0+(2:ℤ)^254).toNat < 2^255 := by omega
    have m : max (((f 0+(2:ℤ)^254).toNat:ℤ)-2^254) 0 = max (f 0) 0 := by
      rw [Int.toNat_of_nonneg (show 0 ≤ f 0 + (2:ℤ)^254 by omega),add_sub_cancel_right]
    have eq : 2 * max (f 0) 0 - f 0 = |f 0| := by
      by_cases hsign : 0 ≤ f 0
      · rw [max_eq_left hsign,abs_of_nonneg hsign]; ring
      · rw [max_eq_right (le_of_not_ge hsign),abs_of_neg (lt_of_not_ge hsign)]; ring
    unfold absPacket at h ⊢
    rw [biased_head n f hf,positive_head _ _ _ low,m]
    have s : series (n+1) f = f 0+2^256*series n g := packet01_head 256 n f
    have t : series (n+1) (fun i ↦ |f i|) =
        |f 0| + 2^256 * series n (fun i ↦ |g i|) := packet01_head 256 n (fun i ↦ |f i|)
    rw [s,t,← h,← eq]
    ring

end EdenPrice.Lanes
#print axioms EdenPrice.Lanes.abs_series
