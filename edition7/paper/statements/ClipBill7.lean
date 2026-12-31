import ClipSignals7
import BorderRows7
import PortTest7

/-! Bill at a boundary profile. Its retained weights need not sum to
the untruncated mass. No change in the denominator of the comparison. -/
namespace Port7.Boundary
open Box7 Signed1329 Arithmetic1329 Fast1329 Finset Packed1329
set_option autoImplicit false
set_option maxHeartbeats 10000000
set_option maxRecDepth 60000

def part (x y : List ℤ) (ai aw ci : Signed1329.Vec) : ℤ :=
  let a := force ai
  let w := force aw
  let g := forceK 8 (force ci)
  let p := forceP g
  let h := forceK 8 p
  let t := forceK 8 a
  tot (span (-42) (3*((max 17 ((0:ℤ)+6)).toNat+15))) fun i =>
    a i * (faster x y 8 p i + (4*b*stepUnit)*across 8 8 0 p i) +
    b*stepUnit^3 * w i * sparse (Z 8) raw g i -
    stepUnit^2 * (w i * auxAt h i + g i * auxAt t i)

theorem part_eq (x y : List ℤ) (a w c : Signed1329.Vec) :
    part x y a w c = sideAt x y 8 8 0 a w c := by
  simp only [part,sideAt,forceK,forceP,force_eq,unchanged,accelerate,sparse_eq,mul_zero,sub_zero]

theorem part_aff (a w c : Signed1329.Vec) :
    Aff fun x => part (axial x) (edge x) a w c := by
  simp only [part_eq,sideAt]
  refine aff_tot _ _ fun i => ?_
  apply Aff.sub _ (constant _)
  apply Aff.add _ (constant _)
  exact (op_aff _ _ _ _ _).left _

def li : Signed1329.Vec := fun i => factor * kernel (rawIn 34598) i
def lo : Signed1329.Vec := fun i => factor * rawIn 34598 i
def price (x : Change) : ℤ :=
  part (axial x) (edge x) li lo Clip.clipInc +
  part (axial x) (edge x) Clip.clipInc Clip.clipOrig li

theorem aff : Aff price :=
  (part_aff li lo Clip.clipInc).add (part_aff Clip.clipInc Clip.clipOrig li)

theorem left_checked : windowTest 0 34598 = true := by decide +kernel

theorem right_truncated : windowTest 0 64650 = false ∧
    0 < atomMass 64650 15 ∧ Signed1329.slot 64650 15 = nx 0 := by
  decide +kernel

theorem exact_bill (x : Change) :
    bill x 0 8 8 34598 64650 = price x := by
  rw [pooled,mix_orig _ _ (support left_checked),mix_inc _ _ (support left_checked),
    Clip.agg_orig,Clip.agg_inc,price,part_eq,part_eq]
  rfl

#print axioms part_eq
#print axioms aff
#print axioms left_checked
#print axioms right_truncated
#print axioms exact_bill
end Port7.Boundary
