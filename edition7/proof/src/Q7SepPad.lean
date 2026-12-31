import Q7SepMax

/-! Repeating the first physical entry and appending zeros after the high cut. -/
noncomputable section
namespace EdenQuad.GridFee
open Paid Gain Cash
set_option autoImplicit false
set_option maxRecDepth 20000
set_option maxHeartbeats 7000000
set_option exponentiation.threshold 30000000

open Finset

abbrev Atlas := Fin 4 → ℕ

def sequence (n : ℕ) (f : ℕ → ℤ) := ∑ k ∈ range n, f k * radix^k
def copyN (n : ℕ) : ℤ := rep 256 1 n
def readStrip (d : ℕ) (b : ℤ) (v : ℕ) : ℤ :=
  ((v % 2^256:ℕ) - b) * copyN (39-d) +
  (((v:ℤ) - b * copyN (69+d)) <<< (256*(39-d)))

def Shape (d : ℕ) (b : ℤ) (X : Atlas) (f : Signal) :=
  ∀ c, (X c:ℤ) = sequence (69+d) (fun k ↦ f (4*k+c.val) + b) ∧
    ((X c % 2^256:ℕ):ℤ) = f c.val + b

def expand (d : ℕ) (b : ℤ) (X : Atlas) : Four := fun c ↦ readStrip d b (X c)

theorem copy_eq (n : ℕ) : copyN n = sequence n (fun _ ↦ 1) := by
  rw [copyN,rep_eq (by decide) (by decide),place_sum]
  rfl

theorem seq_add (n : ℕ) (f : Signal) (c : ℤ) :
    sequence n (fun k ↦ f k + c) = sequence n f + c * copyN n := by
  rw [copy_eq]
  simp only [sequence,add_mul,one_mul,sum_add_distrib,mul_sum]

theorem seq_join (n m : ℕ) (f : Signal) :
    sequence (n+m) f = sequence n f +
      sequence m (fun k ↦ f (n+k)) * radix^n := by
  rw [sequence,sum_range_add,sequence,sequence,sum_mul]
  apply congrArg (_ + ·)
  apply sum_congr rfl
  intro i _
  rw [pow_add]
  ring

theorem col_extend (d : ℕ) (f : Signal) (c : Fin 4) (k : ℕ) :
    signal c (extend d f) k =
      if 108 ≤ k then 0 else f (4*((k:ℤ)+d-39).toNat+c.val) := by
  have e : 40 ≤ (k:ℤ)-68 ↔ 108 ≤ k := by omega
  simp only [signal,extend,col,e,show (k:ℤ)-68+(d:ℤ)+29 = (k:ℤ)+d-39 by omega]

theorem row_padded (d : ℕ) (f : Signal) (c : Fin 4) (hd : d ≤ 16) :
    rowStrip c (extend d f) =
    f c.val * copyN (39-d) + sequence (69+d) (fun k ↦ f (4*k+c.val)) * radix^(39-d) := by
  let g := signal c (extend d f)
  have a : sequence (39-d) g = f c.val * copyN (39-d) := by
    rw [copy_eq,sequence,sequence,mul_sum]
    apply sum_congr rfl
    intro i hi
    have p := mem_range.mp hi
    unfold g
    rw [col_extend,if_neg (by omega),show ((i:ℤ)+d-39).toNat=0 by omega]
    simp
  have b : sequence (69+d) (fun k ↦ g (39-d+k)) =
      sequence (69+d) (fun k ↦ f (4*k+c.val)) := by
    apply sum_congr rfl
    intro i hi
    have p := mem_range.mp hi
    dsimp only [g]
    rw [col_extend,if_neg (by omega),show (((39-d+i:ℕ):ℤ)+d-39).toNat=i by omega]
  have tail : sequence 23 (fun k ↦ g (108+k)) = 0 := by
    exact sum_eq_zero fun k _ ↦ by dsimp only [g];rw [col_extend,if_pos (by omega),zero_mul]
  rw [rowStrip,encode_eq]
  change sequence (108+23) g = _
  rw [seq_join,tail,zero_mul,add_zero,show 108=39-d+(69+d) by omega,
      seq_join,a,b]

theorem padded {d : ℕ} (hd : d ≤ 16) {X : Atlas} {f : Signal} {b : ℤ}
    (h : Shape d b X f) : Strips (expand d b X) (extend d f) := by
  intro c
  rw [expand,readStrip,(h c).2,(h c).1,add_sub_cancel_right,
    seq_add,add_sub_cancel_right,Int.shiftLeft_eq,row_padded _ _ _ hd,radix,pow_mul]

theorem shape_of_bits {d : ℕ} {X : Atlas} {f : Signal} {b : ℤ}
    (sz : ∀ c, X c < 2^(256*(69+d)))
    (atCell : ∀ (c : Fin 4), ∀ k < 69+d, (Raw.digit k (X c):ℤ) = f (4*k+c.val)+b) :
    Shape d b X f := by
  intro c
  constructor
  · calc
      _ = (Carry.packed (2^256) (69+d) (digit 256 (X c)):ℤ) :=
        congrArg (fun n : ℕ ↦ (n:ℤ)) (as_digits 256 (69+d) (X c) (sz c))
      _ = _ := by
        rw [Carry.packed,Nat.cast_sum]
        apply sum_congr rfl
        intro i hi
        rw [Int.natCast_mul,show (digit 256 (X c) i:ℤ) = _ from atCell c i (mem_range.mp hi)]
        simp [radix]
  · simpa [Raw.digit] using atCell c 0 (by omega)

end EdenQuad.GridFee
#print axioms EdenQuad.GridFee.padded
#print axioms EdenQuad.GridFee.shape_of_bits
