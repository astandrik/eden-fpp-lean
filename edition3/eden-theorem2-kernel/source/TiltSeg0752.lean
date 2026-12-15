import TiltDB
import TiltImport
import Zone0376
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0752

private noncomputable def pk3008 : Packet EdenMoment.prices 3008 Bundle0376.v0 :=
  witness% EdenMoment.prices 3008 Zone376.valid0 Bundle0376.v0
private theorem check3008 : test 3008 Bundle0376.v0 (EdenMoment.prices 3008) pk3008.result = true := by decide +kernel
theorem ok3008 : Done EdenMoment.prices 3008 := ⟨Bundle0376.v0,pk3008,check3008⟩

private noncomputable def pk3009 : Packet EdenMoment.prices 3009 Bundle0376.v1 :=
  witness% EdenMoment.prices 3009 Zone376.valid1 Bundle0376.v1
private theorem check3009 : test 3009 Bundle0376.v1 (EdenMoment.prices 3009) pk3009.result = true := by decide +kernel
theorem ok3009 : Done EdenMoment.prices 3009 := ⟨Bundle0376.v1,pk3009,check3009⟩

private noncomputable def pk3010 : Packet EdenMoment.prices 3010 Bundle0376.v2 :=
  witness% EdenMoment.prices 3010 Zone376.valid2 Bundle0376.v2
private theorem check3010 : test 3010 Bundle0376.v2 (EdenMoment.prices 3010) pk3010.result = true := by decide +kernel
theorem ok3010 : Done EdenMoment.prices 3010 := ⟨Bundle0376.v2,pk3010,check3010⟩

private noncomputable def pk3011 : Packet EdenMoment.prices 3011 Bundle0376.v3 :=
  witness% EdenMoment.prices 3011 Zone376.valid3 Bundle0376.v3
private theorem check3011 : test 3011 Bundle0376.v3 (EdenMoment.prices 3011) pk3011.result = true := by decide +kernel
theorem ok3011 : Done EdenMoment.prices 3011 := ⟨Bundle0376.v3,pk3011,check3011⟩
theorem ready : Complete prices 3008 3012 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3008) (EdenMoment.single ok3009)) (EdenMoment.merge (EdenMoment.single ok3010) (EdenMoment.single ok3011)))
end TiltSeg0752
#print axioms TiltSeg0752.ready
