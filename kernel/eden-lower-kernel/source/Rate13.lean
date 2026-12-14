import GraphCheck

/-! Conditional bounds at c = 1.3728496. The input functions and the two
Boolean equalities are explicit. No large table is evaluated in this module. -/
namespace EdenVerify
open EdenAxis EdenFinal EdenLower.IntScan OAI.PlanarFPP

theorem interval_of_checks (g f R : ITables) (U : Full) (V : Starts13 → ℤ) (W : Cells → ℤ)
    (lo : checkAll g f R = true) (hi : upperCheck U V W = true) :
    3843339737/10000000000 ≤ actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ∧
      actualSourceTimeConstant (latticeEmbed ((1,0) : Vertex)) ≤ 434953314/1000000000 := by
  obtain ⟨T,sl,b,cmp⟩ := upper_sound U V W hi
  exact checked_interval _
    (EdenLower.input_of_scan _ _ _ _ (scan_of_check g f R lo)
      (EdenLower.mirror_even _) (EdenResult.geometry _ _ _)) T V W sl b cmp

end EdenVerify
#check EdenVerify.interval_of_checks
#print axioms EdenVerify.interval_of_checks
