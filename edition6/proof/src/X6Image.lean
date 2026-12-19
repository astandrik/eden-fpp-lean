import X6Product
import X6Scan

/-! A dyadic projection on all admissible heights. A 160-bit signed digit contains
one projected lower bound or an unused partial convolution coefficient. -/
namespace Signed1184.Poly
open Finset Scan
set_option autoImplicit false
set_option maxRecDepth 25000
set_option maxHeartbeats 4500000
set_option exponentiation.threshold 1024

def encode (bits n : ℕ) (a : Signal) : ℤ :=
  (List.range n).foldr (fun i z ↦ a i + (z <<< bits)) 0

theorem encode_eq (bits n : ℕ) (a : Signal) :
    encode bits n a = ∑ i ∈ range n, a i * ((2:ℤ)^bits)^i := by
  induction n generalizing a with
  | zero => simp [encode]
  | succ n ih =>
    rw [sum_range_succ',encode,List.range_succ_eq_map,List.foldr_cons,List.foldr_map]
    change a 0 + (encode bits n (fun i ↦ a (i+1)) <<< bits) = _
    rw [Int.shiftLeft_eq,ih,sum_mul]
    simp only [pow_zero,mul_one,pow_succ,mul_assoc]
    rw [add_comm]

def phase (up : Bool) (c start : ℕ) (i k : ℕ) : ℤ :=
  if up then high (start+i) (3*k+c) else low (start+i) (3*k+c)
def line (up : Bool) (a : ℕ) (d : ℕ) (f : Signal) (t : ℕ) : ℤ :=
  pad d (if up then neg f else pos f) (3*t+a)

structure Ink where
  data : Bool → ℕ → ℤ

def Valid (start n : ℕ) (E : Ink) : Prop :=
  ∀ up : Bool, ∀ a < 3, E.data up a = bank (phase up a start) n

def read (E : Ink) (up : Bool) (c d : ℕ) (f : Signal) : ℤ :=
  E.data up c * encode 160 123 (line up c d f)

def photo (E : Ink) (d : ℕ) (f : Signal) : ℤ :=
  (read E false 0 d f + read E false 1 d f + read E false 2 d f) -
  (read E true 0 d f + read E true 1 d f + read E true 2 d f)

def lay (pos : ℕ) (up : Bool) (a d : ℕ) (f : Signal) : Family :=
  window (phase up a pos) (line up a d f)
def pixel (start d : ℕ) (f : Signal) (s t : ℕ) : ℤ :=
  (lay start false 0 d f s t + lay start false 1 d f s t + lay start false 2 d f s t) -
  (lay start true 0 d f s t + lay start true 1 d f s t + lay start true 2 d f s t)

theorem read_eq {start n : ℕ} {E : Ink} (cert : Valid start n E)
    (up : Bool) (c : ℕ) (hc : c < 3) (d : ℕ) (f : Signal) :
    read E up c d f = plane n (lay start up c d f) := by
  rw [read,cert up c hc,encode_eq]
  exact product (phase up c start) (line up c d f) n

theorem photo_eq {start n : ℕ} {E : Ink} (cert : Valid start n E)
    (d : ℕ) (f : Signal) : photo E d f = plane n (pixel start d f) := by
  rw [photo,read_eq cert false 0 (by decide),read_eq cert false 1 (by decide),
    read_eq cert false 2 (by decide),read_eq cert true 0 (by decide),
    read_eq cert true 1 (by decide),read_eq cert true 2 (by decide)]
  simp only [plane_add,plane_sub]
  rfl

theorem pencil (s k a : ℕ) :
    3*(s+k)+a = 3*s+(3*k+a) := by omega

theorem pixel_eq (start d : ℕ) (f : Signal) (s t : ℕ) (hs : s < 98) :
    pixel start d f (25+s) t = adjusted d f (start+t) s := by
  unfold pixel lay adjusted
  rw [show 78 = 3*26 by decide,Series.flatten]
  simp only [at_shift _ _ _ _ hs, phase, line, Bool.false_eq_true, if_false, if_true,
    pencil, ← sum_add_distrib, ← sum_sub_distrib]
  refine sum_congr rfl fun i _ ↦ ?_
  simp only [show 3=2+1 by decide,sum_range_succ,sum_range_zero]
  ring

def Tiny (d : ℕ) (f : Signal) : Prop := ∀ i < nx d, |f i| ≤ 2^62

theorem lay_bound {d : ℕ} {f : Signal} (hf : Tiny d f) (start : ℕ)
    (up : Bool) (a : ℕ) (ha : a < 3) (s t : ℕ) :
    |lay start up a d f s t| ≤ 26 * (2^50 * 2^62) := by
  unfold lay window
  refine (abs_sum_le_sum_abs _ _).trans ?_
  rw [show (26:ℤ) * _ = ∑ _k ∈ range 26, (2:ℤ)^50 * 2^62 by
    rw [sum_const, card_range, nsmul_eq_mul]; norm_num]
  refine sum_le_sum fun k hk ↦ ?_
  have p : |phase up a start t k| ≤ 2^50 := by
    obtain ⟨p,r,w,_⟩ := rounded (start+t) (3*k+a) (by have := mem_range.mp hk; omega)
    unfold phase
    rw [abs_le]
    split <;> omega
  rw [abs_mul]
  refine mul_le_mul p ?_ (abs_nonneg _) (by norm_num)
  split
  · unfold line pad
    split
    · rename_i h
      have q := hf _ h
      rw [abs_le] at q ⊢
      split <;> simp only [neg,pos] <;> omega
    · norm_num
  · norm_num

theorem pixel_bound {d : ℕ} {f : Signal} (hf : Tiny d f)
    (start s t : ℕ) : |pixel start d f s t| ≤ 2^120 := by
  have a := lay_bound hf start false 0 (by decide) s t
  have b := lay_bound hf start false 1 (by decide) s t
  have c := lay_bound hf start false 2 (by decide) s t
  have i := lay_bound hf start true 0 (by decide) s t
  have j := lay_bound hf start true 1 (by decide) s t
  have k := lay_bound hf start true 2 (by decide) s t
  unfold pixel
  simp only [abs_le] at *
  omega

end Signed1184.Poly
#print axioms Signed1184.Poly.encode_eq
#print axioms Signed1184.Poly.photo_eq
#print axioms Signed1184.Poly.pixel_eq
#print axioms Signed1184.Poly.pixel_bound
