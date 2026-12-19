import W6RimExample
import W6MaskExample

set_option autoImplicit false
set_option maxHeartbeats 4000000
set_option maxRecDepth 50000
set_option exponentiation.threshold 21000000
namespace Marked1184.RimReal
open Finset

/-! Nonzero skew correction on a genuine gap of size nineteen.
The two configurations were found in a separate OpenResearch check. The
contact and auxiliary operators here are those of W6Paid, using s-d-h's
data. The example plays no role in the derivation of the upper bound. -/

def low := single 0
def mid : Row := ⟨19,8,by decide⟩
def high := single 19

def firstSteps (y : ℤ) : List Arrow :=
  (List.range 19).map fun i => (((i:ℤ),y),((i:ℤ)+1,y))

def upward : List Arrow :=
  [((0,0),(0,1))] ++ firstSteps 1 ++ [((19,1),(19,2))]
def downward : List Arrow :=
  [((0,0),(0,1)),((0,1),(0,2))] ++ firstSteps 2 ++ [((19,2),(19,1))]

theorem reached :
    MaskExample.replay seed upward = some [low,mid,high] ∧
    MaskExample.replay seed downward = some [low,high,mid] := by
  decide +kernel

theorem constant_eq : Matches 19 stepUnit RimExample.constant (P blank) := by
  have h := RimExample.constant_eq.into 18
  intro i
  rw [show RimExample.constant i = RimExample.constant (i+3*18) by
    unfold RimExample.constant
    rw [show (i+3*18)%3=i%3 by omega]]
  exact h i

theorem separated (r : Row) (hr : r.h = 19) (b : Sig) :
    auxTotal low r blank b = auxFace r b blank := by
  have hl : low.h + 19 ≤ r.h := by rw [hr]; decide
  have hs : (single (-21)).h + 40 ≤ r.h := by rw [hr]; decide
  rw [auxStable hl (show (single (-21)).h+19 ≤ r.h by omega),aux_virtual hs]

def left (i : ℤ) := Arithmetic1184.site 7 RimExample.constant i
def right (i : ℤ) := Signed1184.auxAt (Arithmetic1184.site 8 RimExample.constant) i
def productAt (i : ℤ) := left i * right i
def bill := productAt 7 + (productAt 8 + (productAt 10 + productAt 11))

theorem exactBill : bill = 562200702420875275660855890899913025252143551556448181692152241376909918399016 := by
  decide +kernel

noncomputable def value := (bill : ℝ) / (10^83 : ℝ)

theorem value_pos : 0 < value := by
  rw [value,exactBill]
  norm_num

theorem scaled (i : ℤ) :
    (productAt i:ℝ) = (10^83:ℝ) *
      (outgoing high blank * V (outgoing mid blank)) (i+57) := by
  have hl : Matches 19 (B*stepUnit) left (outgoing high blank) :=
    Matches.site (r := high) constant_eq
  have hr : Matches 19 (B*(B*stepUnit)) right (V (outgoing mid blank)) :=
    Matches.rawAux (Matches.site (r := mid) constant_eq)
  rw [productAt, Int.cast_mul, hl i, hr i, Pi.mul_apply]
  norm_num [B,stepUnit]
  ring

theorem value_eq :
    dot (outgoing high blank) (V (outgoing mid blank)) = value := by
  let p := outgoing high blank * V (outgoing mid blank)
  have loc : ∀ i, p i ≠ 0 → i ∈ ({64,65,67,68}:Finset ℤ) := by
    intro i hi
    rw [show p i = outgoing high blank i * V (outgoing mid blank) i from rfl] at hi
    have hn : i%3 ≠ 0 := fun he => right_ne_zero_of_mul hi (V_is_aux _ he)
    have hb := K_aux high (P blank) i hn (left_ne_zero_of_mul hi)
    dsimp only [high,single] at hb
    simp only [mem_insert,mem_singleton]
    omega
  rw [value,eq_div_iff (by norm_num : (10^83:ℝ) ≠ 0),bill]
  change total p * (10^83:ℝ) = _
  rw [total_on _ loc]
  simp only [Int.cast_add,scaled]
  norm_num [Finset.sum_insert, p,Pi.mul_apply]
  ring

theorem at_left :
    auxTotal low mid blank (outgoing high blank) = -value := by
  rw [separated mid rfl,auxFace,aux_auxiliary,value_eq,sub_zero]

theorem at_right :
    auxTotal low high blank (outgoing mid blank) = value := by
  rw [separated high rfl,auxFace,aux_auxiliary,sub_zero]
  rw [outgoing_at high blank,V_skew _ (K_aux high (P blank)),neg_neg]
  exact value_eq

theorem signs :
    auxTotal low mid blank (outgoing high blank) < 0 ∧
    0 < auxTotal low high blank (outgoing mid blank) := by
  rw [at_left,at_right]
  exact ⟨neg_neg_of_pos value_pos,value_pos⟩

#check reached
#check signs
#print axioms reached
#print axioms separated
#print axioms exactBill
#print axioms at_left
#print axioms at_right
#print axioms signs

end Marked1184.RimReal
