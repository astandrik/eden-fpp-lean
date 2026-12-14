import Stencil

namespace EdenStencil
open EdenBaseFast Wide
open EdenReads (trim trim_lane pack_congr)
variable {k j n a b : Nat}
set_option maxHeartbeats 1500000

def transform2 (k a b : Nat) (f : Nat → Nat → Nat) (x : Nat) :=
  let v := band k (f 0 a) x
  let z := trim (stride k 1) (v >>> (80*(f 1 b*stride k 1)))
  shift (cut k+1) (4+k) (fun j ↦ f (j+2)) z

theorem stride01 (k : Nat) : stride k 0 = (cut k+1) * stride k 1 := by
  rw [stride,stride,show 5+k-0=(5+k-1)+1 by omega,Nat.pow_succ']

theorem inBand (hb : b ≤ cut k) (hn : n < stride k 1) :
    b*stride k 1+n < stride k 0 := by
  have h := Nat.mul_le_mul_right (stride k 1) (show b+1 ≤ cut k+1 by omega)
  rw [Nat.succ_mul] at h
  rw [stride01]
  omega

theorem second_digit (k a : Nat) (hb : b ≤ cut k) (hn : n < stride k 1) :
    digit k (a*stride k 0+(b*stride k 1+n)) 1 = b := by
  rw [rest_digit k a _ 0 (by omega),Nat.sub_zero]
  change (b*stride k 1+n)/stride k 1%(cut k+1) = b
  rw [Nat.mul_comm b, Nat.mul_add_div (show 0<stride k 1 from Nat.pow_pos (Nat.succ_pos _)),
    Nat.div_eq_of_lt hn,Nat.add_zero,Nat.mod_eq_of_lt (by omega : b<cut k+1)]

theorem rest2 (k a b n t : Nat) (h : t < 4+k) :
    digit k (a*stride k 0+(b*stride k 1+n)) (t+2) =
      n / (cut k+1)^(4+k-1-t) % (cut k+1) := by
  have he : b*stride k 1 = (cut k+1)^(4+k-1-t) * ((cut k+1) * (b*(cut k+1)^t)) := by
    unfold stride
    calc
      _ = b * (cut k+1)^(4+k-1-t+1+t) := by rw [show 4+k-1-t+1+t=5+k-1 by omega]
      _ = _ := by rw [Nat.pow_add,Nat.pow_succ];ring
  rw [rest_digit k a _ (t+1) (by omega),show 5+k-1-(t+1)=4+k-1-t by omega,he,
    Nat.mul_add_div (Nat.pow_pos (Nat.succ_pos _)),Nat.mul_add_mod]

theorem transform2_lane {f : Nat → Nat → Nat} (ha : a ≤ cut k) (hb : b ≤ cut k)
    (hn : n < stride k 1) (hf : ∀ j < 6+k, ∀ d ≤ cut k, f j d ≤ cut k) (x : Nat) :
    lane (transform2 k a b f x) n = lane x
      (encode k fun j => f j (digit k (a*stride k 0+(b*stride k 1+n)) j)) := by
  have s1 : stride k 1 = (cut k+1)^(4+k) := by unfold stride;rw [show 5+k-1=4+k by omega]
  have lt : n < (cut k+1)^(4+k) := s1 ▸ hn
  have hh : ∀ t < 4+k, ∀ d < cut k+1, f (t+2) d < cut k+1 :=
    fun t ht d hd ↦ Nat.lt_succ_of_le (hf _ (by omega) _ (by omega))
  have small : number (cut k+1) (fun j ↦ f (j+2)) (4+k) n < stride k 1 := by
    rw [s1];exact number_lt (Nat.succ_pos _) hh n
  have trim_lane' (x : Nat) : lane (trim (stride k 1) x)
      (number (cut k+1) (fun j ↦ f (j+2)) (4+k) n) =
      lane x (number (cut k+1) (fun j ↦ f (j+2)) (4+k) n) := trim_lane x small
  unfold transform2
  dsimp only
  rw [shift_lane (B:=cut k+1) (w:=4+k) (by omega) lt hh,trim_lane', lane_shift_right,
    band_lane (inBand (hf _ (by omega) _ hb) small),encode,show 6+k=4+k+1+1 by omega,
    packFront,packFront,head_digit ha (inBand hb hn),second_digit k a hb hn,number_eq]
  have h : stride k 0 = (cut k+1)^(4+k+1) := by rw [stride01,s1,Nat.pow_succ']
  rw [s1,h]
  congr 3
  apply pack_congr
  intro t ht
  have eq := rest2 k a b n t ht
  rw [s1,h] at eq
  exact congrArg (f (t+2)) eq.symm

def liftBand2 (k j h a b : Nat) := transform2 k a b (liftedExcept k j) h
theorem liftBand2_lane (_hk : k < 5) (ha : a ≤ cut k) (hb : b ≤ cut k)
    (hn : n < stride k 1) (hj : j < 6+k) (hz : digit k (a*stride k 0+(b*stride k 1+n)) j = 0)
    (h : Nat) :
    lane (liftBand2 k j h a b) n =
      lane h (lifted k (a*stride k 0+(b*stride k 1+n))-stride k j) := by
  rw [liftBand2,transform2_lane ha hb hn (by intro q _ d _;unfold liftedExcept;split <;> omega),
    liftIndex hj hz]

#print axioms EdenStencil.liftBand2_lane
end EdenStencil
