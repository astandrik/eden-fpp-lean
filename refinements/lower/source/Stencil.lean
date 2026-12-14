import Stripe
import ReadScatter
import ReadPermute
import LowWire

namespace EdenStencil
open Wide
open EdenBaseFast
open EdenReads (trim trim_lane pack_congr scatter scatter_lane permute permute_lane revDigits revDigits_eq_pack)
set_option maxHeartbeats 1500000
variable {B w i y k j n a : Nat} {f : Nat → Nat → Nat}

def number (B : Nat) (f : Nat → Nat → Nat) : Nat → Nat → Nat
  | 0, _ => 0
  | w+1, i => B * number B f w (i/B) + f w (i%B)

def reorder (B x : Nat) (f : Nat → Nat → Nat) : Nat → Nat → Nat
  | _, 0 => x
  | j, w+1 =>
    let z := reorder B x f (j+1) w
    scatter B w (B^(j+1)) (B^j) (B^j) (fun d ↦ B^j * f w d) z B

theorem reorder_lane (hB : 0 < B) (hi : i < B^w) (hy : y < B^j)
    (hf : ∀ t < w, ∀ d < B, f t d < B) (x : Nat) :
    lane (reorder B x f j w) (B^j*i+y) = lane x (B^j*number B f w i + y) := by
  induction w generalizing j i y with
  | zero =>
    have : i = 0 := by simpa using hi
    simp [reorder, number, this]
  | succ w ih =>
    have qi : i/B < B^w := (Nat.div_lt_iff_lt_mul hB).mpr (by rwa [← Nat.pow_succ])
    have u := Nat.mod_lt i hB
    have low : B^j * f w (i%B) + y < B^(j+1) := by
      have h := Nat.mul_le_mul_left (B^j) (hf w (by omega) _ u)
      rw [Nat.mul_succ] at h
      rw [Nat.pow_succ]
      omega
    have pos : B^j*i+y = B^(j+1)*(i/B)+(B^j*(i%B)+y) := by
      calc
        _ = B^j*(B*(i/B)+i%B)+y := by rw [Nat.div_add_mod]
        _ = _ := by ring
    rw [reorder, pos,scatter_lane hB le_rfl (by rw [Nat.pow_succ]) qi u hy,
      ih qi low (fun t ht ↦ hf t (by omega)),number]
    congr 1
    ring

def shift (B w : Nat) (f : Nat → Nat → Nat) (x : Nat) :=
  trim (B^w) (reorder B (trim (B^w) x) f 0 w)

theorem number_lt (hB : 0 < B) (hf : ∀ t < w, ∀ d < B, f t d < B) (i : Nat) :
    number B f w i < B^w := by
  induction w generalizing i with
  | zero => simp [number]
  | succ w ih =>
    have h := Nat.mul_le_mul_left B (ih (fun t ht ↦ hf t (by omega)) (i/B))
    have := hf w (by omega) _ (Nat.mod_lt i hB)
    rw [Nat.mul_succ] at h
    rw [number,Nat.pow_succ']
    omega

theorem shift_lane (hB : 0 < B) (hi : i < B^w)
    (hf : ∀ t < w, ∀ d < B, f t d < B) (x : Nat) :
    lane (shift B w f x) i = lane x (number B f w i) := by
  have v := reorder_lane hB hi (show 0 < B^0 by simp) hf (trim (B^w) x)
  simp only [Nat.pow_zero,Nat.one_mul,Nat.add_zero] at v
  exact (trim_lane _ hi).trans (v.trans (trim_lane _ (number_lt hB hf i)))

theorem number_eq (B w i : Nat) (f : Nat → Nat → Nat) :
    number B f w i = packDigits B (fun t ↦ f t (i / B^(w-1-t)%B)) w := by
  induction w generalizing i with
  | zero => rfl
  | succ w ih =>
    rw [number,packDigits,ih,Nat.mul_comm B]
    have h := pack_congr B w (fun t ↦ f t (i/B / B^(w-1-t)%B))
      (fun t ↦ f t (i/B^(w+1-1-t)%B)) (by
        intro t ht
        rw [Nat.div_div_eq_div_mul, ← Nat.pow_succ',
          show (w-1-t).succ = w+1-1-t by omega])
    rw [h]
    simp

def band (k a x : Nat) := trim (stride k 0) (x >>> (80*(a*stride k 0)))

theorem band_lane (hn : n < stride k 0) (x a : Nat) :
    lane (band k a x) n = lane x (a*stride k 0+n) :=
  (trim_lane _ hn).trans (lane_shift_right ..)

theorem head_digit (ha : a ≤ cut k) (hn : n < stride k 0) :
    digit k (a*stride k 0+n) 0 = a := by
  have hp : 0 < stride k 0 := Nat.pow_pos (Nat.succ_pos _)
  rw [digit,Nat.mul_comm a,Nat.mul_add_div hp,Nat.div_eq_of_lt hn,Nat.add_zero,
    Nat.mod_eq_of_lt (by omega : a < cut k + 1)]

theorem rest_digit (k a n t : Nat) (h : t < 5+k) :
    digit k (a*stride k 0+n) (t+1) = n / (cut k+1)^(5+k-1-t) % (cut k+1) := by
  have hr : stride k 0 = stride k (t+1)*((cut k+1)*(cut k+1)^t) := by
    unfold stride
    rw [Nat.sub_zero,← Nat.pow_succ',← Nat.pow_add]
    congr 1;omega
  have eq : a * stride k 0 = stride k (t+1)*((cut k+1)*(a*(cut k+1)^t)) := by
    rw [hr];ring
  rw [digit, eq, Nat.mul_add_div (show 0<stride k (t+1) from Nat.pow_pos (Nat.succ_pos _)),
    Nat.mul_add_mod, stride,show 5+k-(t+1)=5+k-1-t by omega]

theorem packFront (B : Nat) (X : Nat → Nat) (w : Nat) :
    packDigits B X (w+1) = X 0 * B^w + packDigits B (fun j => X (j+1)) w := by
  induction w with
  | zero => simp [packDigits]
  | succ w ih =>
    rw [packDigits,ih,packDigits,Nat.pow_succ];ring

def transformB (k a : Nat) (f : Nat → Nat → Nat) (x : Nat) :=
  shift (cut k+1) (5+k) (fun j ↦ f (j+1)) (band k (f 0 a) x)

theorem transformB_lane (ha : a ≤ cut k) (hn : n < stride k 0)
    (hf : ∀ j < 6+k, ∀ d ≤ cut k, f j d ≤ cut k) (x : Nat) :
    lane (transformB k a f x) n = lane x
      (encode k fun j => f j (digit k (a*stride k 0+n) j)) := by
  have hh : ∀ t < 5+k, ∀ d < cut k+1, f (t+1) d < cut k+1 :=
    fun t ht d hd ↦ Nat.lt_succ_of_le (hf _ (by omega) _ (by omega))
  change n < (cut k+1)^(5+k) at hn
  rw [transformB,shift_lane (w:=5+k) (B:=cut k+1) (Nat.succ_pos _) hn hh,band_lane (number_lt (Nat.succ_pos _) hh n),
    encode, show 6+k = (5+k)+1 by omega,packFront,head_digit ha hn,number_eq]
  congr 2
  apply pack_congr
  intro t ht
  rw [rest_digit k a n t ht]

def liftedExcept (k j : Nat) (i d : Nat) := if i = j then 0 else min (cut k) (d+1)
def lift (k j h : Nat) := shift (cut k+1) (6+k) (liftedExcept k j) h
def liftBand (k j h a : Nat) := transformB k a (liftedExcept k j) h

theorem edit (B : Nat) (X Y : Nat → Nat) (j w : Nat) (hj : j < w)
    (he : ∀ i < w, X i = if i=j then Y i+1 else Y i) :
    packDigits B X w = packDigits B Y w + B^(w-1-j) := by
  induction w with
  | zero => omega
  | succ w ih =>
    rw [packDigits,packDigits,he w (by omega)]
    by_cases h : w = j
    · subst j
      have s := pack_congr B w X Y (by intro i hi;rw [he i (by omega),if_neg (by omega)])
      simp [s,Nat.add_assoc]
    · rw [if_neg h,ih (by omega) (fun i hi ↦ he _ (by omega)),Nat.add_mul,
        ← Nat.pow_succ,show (w-1-j).succ = w+1-1-j by omega]
      omega

theorem liftIndex (hj : j < 6+k) (hz : digit k n j = 0) :
    (encode k fun i ↦ liftedExcept k j i (digit k n i)) = lifted k n - stride k j := by
  have pos : 1 ≤ cut k := by unfold cut;split <;> decide
  unfold lifted stride encode
  have t := edit (cut k+1) (fun i ↦ min (cut k) (digit k n i+1))
    (fun i ↦ liftedExcept k j i (digit k n i)) j (6+k) hj (by
      intro i _
      unfold liftedExcept
      by_cases h : i = j
      · subst i; simp [hz,Nat.min_eq_right pos]
      · simp [h])
  rw [t,show 6+k-1-j=5+k-j by omega,Nat.add_sub_cancel]

theorem liftBand_lane (_hk : k < 6) (ha : a ≤ cut k) (hn : n < stride k 0)
    (hj : j < 6+k) (hz : digit k (a*stride k 0+n) j = 0) (h : Nat) :
    lane (liftBand k j h a) n = lane h (lifted k (a*stride k 0+n) - stride k j) := by
  rw [liftBand,transformB_lane ha hn (by intro q _ d _;unfold liftedExcept;split <;> omega),
    liftIndex hj hz]

theorem lift_lane (_hk : k < 6) (hn : n < count k) (hj : j < 6+k) (hz : digit k n j = 0) (h : Nat) :
    lane (lift k j h) n = lane h (lifted k n - stride k j) := by
  rw [lift,shift_lane (Nat.succ_pos _) hn (by
    intro q _ d _;unfold liftedExcept;split <;> omega),number_eq]
  rw [← liftIndex hj hz]
  congr 1
  unfold encode
  apply pack_congr
  intro q hq
  rw [digit,stride,show 6+k-1-q=5+k-q by omega]

#print axioms EdenStencil.liftBand_lane
#print axioms EdenStencil.lift_lane
end EdenStencil
