import Stencil
namespace EdenStencil
open Wide EdenBaseFast
open EdenReads (permute permute_lane revDigits revDigits_eq_pack pack_congr)
variable {B w i k a n : Nat}
set_option maxHeartbeats 1500000

def upB (k a m x : Nat) :=
  transformB k a (fun j d ↦ if j = 5+k then 0 else min (cut k) (d+m)) x

theorem upB_lane (_hk : k < 5) (ha : a ≤ cut k) (hn : n < stride k 0) (m x : Nat) :
    lane (upB k a m x) n = lane x (EdenLowWire.raised k (a*stride k 0+n) m) := by
  rw [upB,transformB_lane ha hn (by intro j _ d _; split <;> omega)]
  rfl

theorem first_zeros (B w : Nat) (F : Nat → Nat) (h : F 0 = 0) :
    packDigits B F (w+1) = packDigits B (fun j ↦ F (j+1)) w := by
  rw [packFront,h, Nat.zero_mul,Nat.zero_add]

def raisedTopB (k m x : Nat) :=
  shift (cut k+1) (5+k) (fun _ d ↦ min (cut k) (d+m))
    (permute (cut k+1) (5+k) x)

theorem number_digit {j : Nat} (hB : 0 < B) (hj : j < w) (i : Nat)
    (f : Nat → Nat → Nat) (hf : ∀ t < w, ∀ d < B, f t d < B) :
    number B f w i / B^j % B = f (w-1-j) (i/B^j % B) := by
  induction w generalizing i j with
  | zero => omega
  | succ w ih =>
    have u := hf w (by omega) _ (Nat.mod_lt i hB)
    cases j with
    | zero =>
      rw [number,Nat.pow_zero,Nat.div_one,Nat.div_one,Nat.mul_add_mod,Nat.mod_eq_of_lt u]
      simp
    | succ j =>
      have div : number B f (w+1) i / B = number B f w (i/B) := by
        rw [number,Nat.mul_add_div hB,Nat.div_eq_of_lt u,Nat.add_zero]
      rw [Nat.pow_succ',← Nat.div_div_eq_div_mul, div,← Nat.div_div_eq_div_mul i,
        ih (by omega) _ (fun t ht ↦ hf t (by omega)),
        show w+1-1-(j+1)=w-1-j by omega]

theorem top_index (k a i m : Nat) :
    EdenLowWire.top k (a*stride k 0+i) m =
      revDigits (cut k+1) (5+k)
        (number (cut k+1) (fun _ d ↦ min (cut k) (d+m)) (5+k) i) := by
  have hf : ∀ t < 5+k, ∀ d < cut k + 1, (fun _ d ↦ min (cut k) (d+m)) t d < cut k+1 :=
    by intro _ _ _ _;exact Nat.lt_succ_of_le (min_le_left ..)
  rw [EdenLowWire.top,encode,show 6+k = (5+k)+1 by omega,
    first_zeros _ _ _ (by simp),revDigits_eq_pack (Nat.succ_pos _) (number_lt (Nat.succ_pos _) hf i)]
  apply pack_congr
  intro t ht
  rw [number_digit (Nat.succ_pos _) ht _ _ hf, if_neg (by omega : t+1 ≠ 0)]
  have he : (5+k)+1-(t+1) = (5+k-1-t)+1 := by omega
  rw [he,rest_digit k a i _ (by omega),show 5+k-1-(5+k-1-t) = t by omega]

theorem raisedTopB_lane (hk : k < 5) (a : Nat) (hn : n < stride k 0) (m x : Nat) :
    lane (raisedTopB k m x) n = lane x (EdenLowWire.top k (a*stride k 0+n) m) := by
  have hf : ∀ t < 5+k, ∀ d < cut k+1, (fun _ d ↦ min (cut k) (d+m)) t d < cut k+1 :=
    by intro _ _ _ _;exact Nat.lt_succ_of_le (min_le_left ..)
  change n < (cut k+1)^(5+k) at hn
  rw [raisedTopB,shift_lane (B:=cut k+1) (w:=5+k) (by omega) hn hf,
    permute_lane _ hk (number_lt (Nat.succ_pos _) hf _),top_index]

#print axioms EdenStencil.upB_lane
#print axioms EdenStencil.raisedTopB_lane
end EdenStencil
