import TiltDB
import TiltImport
import Zone0335
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0671

private noncomputable def pk2684 : Packet EdenMoment.prices 2684 Bundle0335.v4 :=
  witness% EdenMoment.prices 2684 Zone335.valid4 Bundle0335.v4
private theorem check2684 : test 2684 Bundle0335.v4 (EdenMoment.prices 2684) pk2684.result = true := by decide +kernel
theorem ok2684 : Done EdenMoment.prices 2684 := ⟨Bundle0335.v4,pk2684,check2684⟩

private noncomputable def pk2685 : Packet EdenMoment.prices 2685 Bundle0335.v5 :=
  witness% EdenMoment.prices 2685 Zone335.valid5 Bundle0335.v5
private theorem check2685 : test 2685 Bundle0335.v5 (EdenMoment.prices 2685) pk2685.result = true := by decide +kernel
theorem ok2685 : Done EdenMoment.prices 2685 := ⟨Bundle0335.v5,pk2685,check2685⟩

private noncomputable def pk2686 : Packet EdenMoment.prices 2686 Bundle0335.v6 :=
  witness% EdenMoment.prices 2686 Zone335.valid6 Bundle0335.v6
private theorem check2686 : test 2686 Bundle0335.v6 (EdenMoment.prices 2686) pk2686.result = true := by decide +kernel
theorem ok2686 : Done EdenMoment.prices 2686 := ⟨Bundle0335.v6,pk2686,check2686⟩

private noncomputable def pk2687 : Packet EdenMoment.prices 2687 Bundle0335.v7 :=
  witness% EdenMoment.prices 2687 Zone335.valid7 Bundle0335.v7
private theorem check2687 : test 2687 Bundle0335.v7 (EdenMoment.prices 2687) pk2687.result = true := by decide +kernel
theorem ok2687 : Done EdenMoment.prices 2687 := ⟨Bundle0335.v7,pk2687,check2687⟩
theorem ready : Complete prices 2684 2688 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2684) (EdenMoment.single ok2685)) (EdenMoment.merge (EdenMoment.single ok2686) (EdenMoment.single ok2687)))
end TiltSeg0671
#print axioms TiltSeg0671.ready
