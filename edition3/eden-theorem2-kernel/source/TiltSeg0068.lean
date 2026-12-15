import TiltDB
import TiltImport
import Zone0034
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0068

private noncomputable def pk272 : Packet EdenMoment.prices 272 Bundle0034.v0 :=
  witness% EdenMoment.prices 272 Zone34.valid0 Bundle0034.v0
private theorem check272 : test 272 Bundle0034.v0 (EdenMoment.prices 272) pk272.result = true := by decide +kernel
theorem ok272 : Done EdenMoment.prices 272 := ⟨Bundle0034.v0,pk272,check272⟩

private noncomputable def pk273 : Packet EdenMoment.prices 273 Bundle0034.v1 :=
  witness% EdenMoment.prices 273 Zone34.valid1 Bundle0034.v1
private theorem check273 : test 273 Bundle0034.v1 (EdenMoment.prices 273) pk273.result = true := by decide +kernel
theorem ok273 : Done EdenMoment.prices 273 := ⟨Bundle0034.v1,pk273,check273⟩

private noncomputable def pk274 : Packet EdenMoment.prices 274 Bundle0034.v2 :=
  witness% EdenMoment.prices 274 Zone34.valid2 Bundle0034.v2
private theorem check274 : test 274 Bundle0034.v2 (EdenMoment.prices 274) pk274.result = true := by decide +kernel
theorem ok274 : Done EdenMoment.prices 274 := ⟨Bundle0034.v2,pk274,check274⟩

private noncomputable def pk275 : Packet EdenMoment.prices 275 Bundle0034.v3 :=
  witness% EdenMoment.prices 275 Zone34.valid3 Bundle0034.v3
private theorem check275 : test 275 Bundle0034.v3 (EdenMoment.prices 275) pk275.result = true := by decide +kernel
theorem ok275 : Done EdenMoment.prices 275 := ⟨Bundle0034.v3,pk275,check275⟩
theorem ready : Complete prices 272 276 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok272) (EdenMoment.single ok273)) (EdenMoment.merge (EdenMoment.single ok274) (EdenMoment.single ok275)))
end TiltSeg0068
#print axioms TiltSeg0068.ready
