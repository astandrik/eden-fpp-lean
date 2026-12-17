import NextWBase
import MoreMemoFactoredProof
import MoreDiffSize

/-! A one-word exact transfer of a finite linear form. This proof has no
    assumptions about the generated data other than an executable test. -/
namespace Memo897.NextW
open Arithmetic897 Accelerate897 Finset
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 3500000
set_option exponentiation.threshold 1000000

/-- The supported signals are exactly those that vanish outside the current read window. -/
def Supported (f : Sig) : Prop :=
  ∀ i : Int, ¬ (-33 ≤ i ∧ i < 45) → f i = 0

theorem supported_hit (d u : Nat) : Supported (hitB d u) := by
  intro i ho
  rw [hitB,cut_at,if_neg (by omega)]

def unitAt (k : Nat) (i : Int) : Int := if i=(k:Int)-33 then 1 else 0

theorem sample_unit (w : Nat → Int) (i : Int) :
    (∑ k ∈ range 78, unitAt k i * w k) =
      if -33 ≤ i ∧ i < 45 then w (i+33).toNat else 0 := by
  by_cases h : -33 ≤ i ∧ i < 45
  · rw [if_pos h, Finset.sum_eq_single_of_mem (i+33).toNat (Finset.mem_range.mpr (by omega))]
    · simp only [unitAt, if_pos (show i=((i+33).toNat:Int)-33 by omega), one_mul]
    · intro k _ hk
      rw [unitAt, if_neg (by omega), zero_mul]
  · rw [if_neg h]
    refine Finset.sum_eq_zero fun k hk => ?_
    have lt := Finset.mem_range.mp hk
    rw [unitAt, if_neg (by omega), zero_mul]

theorem basis_packed : Packed897.VecEnc 78 ((2:Int)^168) basisCode unitAt := by
  intro i
  unfold Packed897.Enc
  rw [sample_unit (fun k => ((2:Int)^168)^k) i]
  simp only [basisCode,pow_mul]

theorem supported_packed (f : Sig) (hf : Supported f) :
    Packed897.VecEnc 78 1 f (fun k i => unitAt k i * f ((k:Int)-33)) := by
  intro i
  unfold Packed897.Enc
  simp only [one_pow, mul_one]
  rw [sample_unit (fun k => f ((k:Int)-33)) i]
  split
  · rw [show ((i+33).toNat:Int)-33=i by omega]
  next hn => exact hf i hn

def Encoded (F : Sig → Int) : Prop :=
  ∀ {n : Nat} {V : Int} {x : Sig} {g : Nat → Sig}, Packed897.VecEnc n V x g →
    Packed897.Enc n V (F x) (fun k => F (g k))

theorem encoded_form (row : Form) : Encoded (applyForm row) := by
  intro n V x g h
  exact Packed897.enc_fold (n:=n) (V:=V) row
    (a:=fun e => e.2*x e.1) (b:=fun k e => e.2*g k e.1)
    (fun e _ => (h e.1).mul e.2)

theorem encoded_right (v : Nat) (i : Int) : Encoded (fun f => trueRight v f i) := by
  intro n V x g h
  simp only [trueRight,linearDiff_eq,diffD_eq]
  exact h.diff v 0 (-4) false i

theorem form_limit (row : Form) (f : Sig) (hf : Packed897.Limit f 1) :
    |applyForm row f| ≤ (mass row : Int) := by
  have go (xs : Form) (z : Int) (n : Nat) (hz : |z| ≤ (n:Int)) :
      |xs.foldl (fun t p => t + p.2 * f p.1) z| ≤
      ((xs.foldl (fun a p => a + p.2.natAbs) n : Nat) : Int) := by
    induction xs generalizing z n with
    | nil => exact hz
    | cons item xs ih =>
      simp only [List.foldl_cons]
      apply ih
      have step : |item.2 * f item.1| ≤ |item.2| := by
        simpa only [mul_one] using
          (Packed897.box_mul (le_refl |item.2|) (hf item.1))
      have bound := (abs_add_le z (item.2 * f item.1)).trans (add_le_add hz step)
      rw [Nat.cast_add]
      have ha : |item.2| = (item.2.natAbs:Int) := by
        by_cases hh : 0 ≤ item.2
        · rw [abs_of_nonneg hh]; omega
        · rw [abs_of_neg (by omega : item.2<0)]; omega
      rw [← ha]
      exact bound
  exact go row 0 0 (by decide)

theorem encoded_scale (F : Sig → Int) (hF : Encoded F) (f : Sig) (z : Int) :
    F (fun i => f i * z) = F f * z := by
  have e0 : Packed897.VecEnc 0 1 (fun _ => 0) (fun _ _ => 0) := by
    intro i; simp [Packed897.Enc]
  have zero : F (fun _ => 0) = 0 := by
    simpa only [Packed897.Enc,range_zero,sum_empty] using hF e0
  have e : Packed897.VecEnc 2 z (fun i => f i * z)
      (fun k i => if k=0 then 0 else f i) := by
    intro i
    simp [Packed897.Enc,sum_range_succ]
  simpa [Packed897.Enc,sum_range_succ,zero] using hF e

private theorem head_step (n : Nat) (f : Nat → Int) (M : Int) :
    (∑ i ∈ range (n+1), f i * M^i) =
      f 0 + M * ∑ i ∈ range n, f (i+1)*M^i := by
  rw [sum_range_succ',Finset.mul_sum]
  simp only [pow_zero,mul_one]
  rw [add_comm]
  congr 1
  refine Finset.sum_congr rfl fun k _ => ?_
  rw [pow_succ]
  ring

theorem exact_zero (n : Nat) (q : Nat → Int)
    (bound : ∀ k<n, |q k| < (2:Int)^168)
    (ok : (∑ k ∈ range n, q k * ((2:Int)^168)^k) = 0) :
    ∀ k<n, q k=0 := by
  induction n generalizing q with
  | zero => simp
  | succ n ih =>
    rw [head_step] at ok
    let tailSum := ∑ i ∈ range n, q (i+1) * ((2:Int)^168)^i
    change q 0 + (2:Int)^168 * tailSum = 0 at ok
    have small := abs_lt.mp (bound 0 (by omega))
    have first : q 0 = 0 := by omega
    have tail0 : tailSum = 0 := by omega
    intro k hk
    cases k with
    | zero => exact first
    | succ k => exact ih (fun j => q (j+1)) (fun t ht => bound (t+1) (by omega)) tail0 k (by omega)

theorem diff_basis (v : Nat) (hv : v < 8) (i : Int) (row : Form)
    (ok : checkRow v i row = true) :
    ∀ k<78, applyForm row (unitAt k) = trueRight v (unitAt k) i := by
  rw [checkRow,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq] at ok
  let q := fun k => applyForm row (unitAt k) - trueRight v (unitAt k) i
  have bound (k) (_ : k<78) : |q k| < (2:Int)^168 := by
    have lim : Packed897.Limit (unitAt k) 1 := by
      intro j
      unfold unitAt
      split <;> decide
    have r := form_limit row _ lim
    have t : |trueRight v (unitAt k) i| ≤ 10^48*1 := by
      rw [trueRight,linearDiff_eq,diffD_eq]
      exact lim.diff hv 0 (-4) false i
    have h := ok.1
    have h' := (abs_sub (applyForm row (unitAt k)) (trueRight v (unitAt k) i)).trans (add_le_add r t)
    unfold q
    omega
  have z := ((encoded_form row) basis_packed).sub ((encoded_right v i) basis_packed)
  unfold Packed897.Enc at z
  have ok' : (∑ k ∈ range 78, q k * ((2:Int)^168)^k) = 0 := z.symm.trans (sub_eq_zero.mpr ok.2)
  exact fun k hk => sub_eq_zero.mp (exact_zero 78 q bound ok' k hk)

theorem checkRow_sound (v : Nat) (hv : v < 8) (i : Int) (row : Form)
    (ok : checkRow v i row = true) (f : Sig) (hf : Supported f) :
    applyForm row f = trueRight v f i := by
  have a := encoded_form row (supported_packed f hf)
  have b0 := encoded_right v i (supported_packed f hf)
  unfold Packed897.Enc at a b0
  simp only [one_pow, mul_one] at a b0
  refine a.trans (Eq.trans ?_ b0.symm)
  refine Finset.sum_congr rfl fun k hk => ?_
  have left := encoded_scale _ (encoded_form row) (unitAt k) (f ((k:Int)-33))
  have right := encoded_scale _ (encoded_right v i) (unitAt k) (f ((k:Int)-33))
  have same := diff_basis v hv i row ok k (Finset.mem_range.mp hk)
  exact left.trans ((congrArg (fun z => z * f ((k:Int)-33)) same).trans right.symm)

#print axioms diff_basis
#print axioms checkRow_sound
end Memo897.NextW
