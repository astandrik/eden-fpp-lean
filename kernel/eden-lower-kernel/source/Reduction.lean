import Physical
import ScanCheck
import JointWall
import FinalData
import PriceBridge

/-! Composition with the original statement. No probabilistic hypotheses occur
on the lower side. The three arrays have to pass the integer checker. -/
noncomputable section
namespace EdenResult
open OAI.PlanarFPP EdenLower EdenAxis EdenFinal EdenInternal EdenPrices
open EdenPrices.Data13 EdenLower.IntScan

theorem geometry (g f R : Tables) (n k : ℕ) :
    ∃ d : ℕ, Physical (1 : ZMod (d+13)) (evenTable g) (oddTable f) (evenTable R)
      (costOf (evenTable g) (oddTable f) (evenTable R)) ∧
      ∀ H, Realization (1 : ZMod (d+13)) n k H :=
  ⟨2*(n+k),(physical_mirror g f R).1 _,EdenJoint.realization n k⟩

theorem lower_of_integers (g f R : ITables) (ok : checkAll g f R = true) :
    (3843339737:ℝ) / 10000000000 ≤ mu :=
  lower_axis _ (input_of_scan _ _ _ _ (scan_of_check g f R ok) (mirror_even _)
    (geometry _ _ _))

theorem reduction (g f R : ITables) (ok : checkAll g f R = true)
    (T : Counts Cells Starts13) (V : Starts13 → ℤ)
    (dg : CountsAtLeast (degreeLabel T) degrees)
    (rem : CountsAtLeast (residueLabel T V) residues)
    (ds : CountsAtLeast (delta T V) deltas)
    (cmp : FiniteBlockComparison (strategy T)) :
    1153/3000 < actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) < 87/200 :=
  strict_of_scan _ _ _ _ (scan_of_check g f R ok) (mirror_even _) (geometry _ _ _)
    T V (T.rounded V) (EdenPrices.sl T V dg rem) (bounds_of_deltas T V ds) cmp

end EdenResult
end
#check EdenResult.reduction
#print axioms EdenResult.geometry
#print axioms EdenResult.lower_of_integers
#print axioms EdenResult.reduction
