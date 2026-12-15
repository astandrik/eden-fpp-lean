import TiltDB
import TiltImport
import Zone0254
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0508

private noncomputable def pk2032 : Packet EdenMoment.prices 2032 Bundle0254.v0 :=
  witness% EdenMoment.prices 2032 Zone254.valid0 Bundle0254.v0
private theorem check2032 : test 2032 Bundle0254.v0 (EdenMoment.prices 2032) pk2032.result = true := by decide +kernel
theorem ok2032 : Done EdenMoment.prices 2032 := ⟨Bundle0254.v0,pk2032,check2032⟩

private noncomputable def pk2033 : Packet EdenMoment.prices 2033 Bundle0254.v1 :=
  witness% EdenMoment.prices 2033 Zone254.valid1 Bundle0254.v1
private theorem check2033 : test 2033 Bundle0254.v1 (EdenMoment.prices 2033) pk2033.result = true := by decide +kernel
theorem ok2033 : Done EdenMoment.prices 2033 := ⟨Bundle0254.v1,pk2033,check2033⟩

private noncomputable def pk2034 : Packet EdenMoment.prices 2034 Bundle0254.v2 :=
  witness% EdenMoment.prices 2034 Zone254.valid2 Bundle0254.v2
private theorem check2034 : test 2034 Bundle0254.v2 (EdenMoment.prices 2034) pk2034.result = true := by decide +kernel
theorem ok2034 : Done EdenMoment.prices 2034 := ⟨Bundle0254.v2,pk2034,check2034⟩

private noncomputable def pk2035 : Packet EdenMoment.prices 2035 Bundle0254.v3 :=
  witness% EdenMoment.prices 2035 Zone254.valid3 Bundle0254.v3
private theorem check2035 : test 2035 Bundle0254.v3 (EdenMoment.prices 2035) pk2035.result = true := by decide +kernel
theorem ok2035 : Done EdenMoment.prices 2035 := ⟨Bundle0254.v3,pk2035,check2035⟩
theorem ready : Complete prices 2032 2036 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2032) (EdenMoment.single ok2033)) (EdenMoment.merge (EdenMoment.single ok2034) (EdenMoment.single ok2035)))
end TiltSeg0508
#print axioms TiltSeg0508.ready
