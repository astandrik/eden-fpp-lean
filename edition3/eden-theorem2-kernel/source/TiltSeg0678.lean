import TiltDB
import TiltImport
import Zone0339
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0678

private noncomputable def pk2712 : Packet EdenMoment.prices 2712 Bundle0339.v0 :=
  witness% EdenMoment.prices 2712 Zone339.valid0 Bundle0339.v0
private theorem check2712 : test 2712 Bundle0339.v0 (EdenMoment.prices 2712) pk2712.result = true := by decide +kernel
theorem ok2712 : Done EdenMoment.prices 2712 := ⟨Bundle0339.v0,pk2712,check2712⟩

private noncomputable def pk2713 : Packet EdenMoment.prices 2713 Bundle0339.v1 :=
  witness% EdenMoment.prices 2713 Zone339.valid1 Bundle0339.v1
private theorem check2713 : test 2713 Bundle0339.v1 (EdenMoment.prices 2713) pk2713.result = true := by decide +kernel
theorem ok2713 : Done EdenMoment.prices 2713 := ⟨Bundle0339.v1,pk2713,check2713⟩

private noncomputable def pk2714 : Packet EdenMoment.prices 2714 Bundle0339.v2 :=
  witness% EdenMoment.prices 2714 Zone339.valid2 Bundle0339.v2
private theorem check2714 : test 2714 Bundle0339.v2 (EdenMoment.prices 2714) pk2714.result = true := by decide +kernel
theorem ok2714 : Done EdenMoment.prices 2714 := ⟨Bundle0339.v2,pk2714,check2714⟩

private noncomputable def pk2715 : Packet EdenMoment.prices 2715 Bundle0339.v3 :=
  witness% EdenMoment.prices 2715 Zone339.valid3 Bundle0339.v3
private theorem check2715 : test 2715 Bundle0339.v3 (EdenMoment.prices 2715) pk2715.result = true := by decide +kernel
theorem ok2715 : Done EdenMoment.prices 2715 := ⟨Bundle0339.v3,pk2715,check2715⟩
theorem ready : Complete prices 2712 2716 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2712) (EdenMoment.single ok2713)) (EdenMoment.merge (EdenMoment.single ok2714) (EdenMoment.single ok2715)))
end TiltSeg0678
#print axioms TiltSeg0678.ready
