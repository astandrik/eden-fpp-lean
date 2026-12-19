import X6Lift

/-! From shared lower matrices to all raw contact packets. The 512-bit cells of
the unaltered packet have enough headroom for a second signed term. -/
namespace Signed1184.Frame
open Finset Packed1184 Digits Lift Screen Poly
open Layout (peak)
set_option autoImplicit false
set_option maxHeartbeats 6000000
set_option maxRecDepth 22000
set_option exponentiation.threshold 1000000

def column (A : Input) (d e j : ℕ) : ℤ :=
  if A.cells j == 0 then 0 else encode 512 (nx d) (short d e A j)
def sheet (A : Input) (d e : ℕ) : ℤ :=
  encode (512*nx d) ny (column A d e)
def reducedWord (p : ℕ) (A : Input) (d e : ℕ) :=
  ((p:ℤ) - amount*sheet A d e).toNat

theorem layout (p marker : ℕ) (A : Input) (d e : ℕ) :
    Layout.test p marker A.cells d e =
      ((reducedWord p A d e &&& marker) == marker) := by rfl

theorem colEq (A : Input) (d e j : ℕ) :
    column A d e j = ∑ i ∈ range (nx d), short d e A j i * ((2:ℤ)^512)^i := by
  unfold column
  split
  · rename_i eq
    have z : ∀ i, A.record j i = 0 := by
      intro i
      simp [Input.record,Screen.val,eq_of_beq eq]
    have p : ∀ m, peak (A.record j) m = 0 := by
      intro m
      induction m with
      | zero => exact z 0
      | succ n ih => simp [peak,z,ih]
    simp [short,p,z]
  · exact encode_eq _ _ _

theorem sheetEq (A : Input) (d e : ℕ) :
    sheet A d e = Series.grid (nx d) ny (2^bits) (fun i j ↦ short d e A j i) := by
  rw [sheet,encode_eq,Series.grid]
  refine sum_congr rfl fun j _ ↦ ?_
  rw [colEq,sum_mul]
  refine sum_congr rfl fun i _ ↦ ?_
  unfold bits
  rw [pow_mul 2,pow_add,pow_mul]
  ring

theorem marginBound {A : Input} {d e u v : ℕ} (hd : d < 21) (hu : u < 11)
    (hv : v < 11) (i j : ℕ) :
    |cBase d u v i j - amount * short d e A j i| < 2^(bits-1) := by
  have a := abs_cBase_tight d u v i j hd hu hv
  have t := mul_le_mul_of_nonneg_left (size d e A j i) positive.le
  rw [← abs_of_nonneg positive.le] at t
  rw [← abs_mul] at t
  refine (abs_sub _ _).trans_lt (lt_of_le_of_lt (add_le_add a t) ?_)
  decide +kernel

theorem positiveGrid {d u v : ℕ} (hd : d < 21) (hu : u < 11) (hv : v < 11) :
    (packetBase d u v:ℤ) =
      Series.grid (nx d) ny (2^bits) (cBase d u v) +
      Series.grid (nx d) ny (2^bits) (fun _ _ ↦ 2^(bits-1)) := by
  rw [packetBase_correct _ _ _ hu hv,Series.linear]
  apply Int.toNat_of_nonneg
  unfold Series.grid
  refine sum_nonneg fun j _ ↦ sum_nonneg fun i _ ↦ ?_
  have k := abs_cBase d u v i j hd hu hv
  exact mul_nonneg (by have := (abs_lt.mp k).1; dsimp; omega) (by positivity)

theorem stripe_digit (d i j : ℕ) (hi : i < nx d) (hj : j < ny) :
    (stripe d).testBit (bits*(nx d*j+i)+(bits-1)) = true := by
  unfold stripe cols
  rw [Nat.mul_add, ← Nat.mul_assoc, Nat.add_assoc]
  exact has _ _ _ _ _ hj (has _ _ _ _ _ hi (by decide))

def test (p marker : ℕ) (A : Input) (d e : ℕ) : Bool :=
  (reducedWord p A d e &&& marker) == marker

theorem test_ok {d e u v : ℕ} (hd : d < 21) (hu : u < 11) (hv : v < 11) (de : d ≤ e)
    (A : Input) (h : test (packetBase d u v) (stripe d) A d e = true) :
    comparison d e (fun i j ↦ A.record j i) (cBase d u v) := by
  let f := fun i j ↦ cBase d u v i j - amount * short d e A j i
  have p : reducedWord (packetBase d u v) A d e =
      (Series.grid (nx d) ny (2^bits) f +
       Series.grid (nx d) ny (2^bits) (fun _ _ ↦ 2^(bits-1))).toNat := by
    have a : Series.grid (nx d) ny (2^bits) f =
        Series.grid (nx d) ny (2^bits) (cBase d u v) - amount * sheet A d e := by
      rw [sheetEq]
      simp only [f,Series.grid,sub_mul,mul_sum,mul_assoc,sum_sub_distrib]
    rw [a,reducedWord,positiveGrid hd hu hv,add_sub_right_comm]
  let x := Series.expansion (nx d) ny bits _ (by unfold nx;omega) f
    (fun i _ j _ ↦ marginBound hd hu hv i j) p
  apply shorten de
  intro i hi j hj
  have a := high_bit (by decide : 0<bits) (eq_of_beq h) (stripe_digit d i j hi hj)
  rw [Nat.mul_add, ← Nat.mul_assoc] at a
  have pos := Plane.transfer (by decide) x i j hi hj a
  change 0 ≤ f ((nx d*j+i)%nx d) ((nx d*j+i)/nx d) at pos
  have np : 0 < nx d := by unfold nx; omega
  rw [Nat.add_comm (nx d*j),Nat.add_mul_mod_self_left,Nat.mod_eq_of_lt hi,
    Nat.add_mul_div_left _ _ np,Nat.div_eq_of_lt hi,zero_add] at pos
  exact sub_nonneg.mp pos

theorem certified {d e u v : ℕ} {A : Input}
    (hd : d < 21) (hu : u < 11) (hv : v < 11) (de : d ≤ e)
    (cmp : test (packetBase d u v) (stripe d) A d e = true)
    (proof : Ray.reduced e 0 (fun i j ↦ A.record j i)) : Ray.reduced d 0 (cBase d u v) :=
  Lift.monotone de proof (test_ok hd hu hv de A cmp)

def empty : Input := ⟨fun _ ↦ 0, 0,fun _ ↦ 0,fun _ ↦ 0⟩
theorem empty_proof (d : ℕ) : Ray.reduced d 0 (fun i j ↦ empty.record j i) := by
  intro l r _ _
  simp [empty,Input.record,Screen.val]

end Signed1184.Frame
#print axioms Signed1184.Frame.layout
#print axioms Signed1184.Frame.sheetEq
#print axioms Signed1184.Frame.marginBound
#print axioms Signed1184.Frame.test_ok
#print axioms Signed1184.Frame.certified
#print axioms Signed1184.Frame.empty_proof
