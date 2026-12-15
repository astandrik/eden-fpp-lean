import TiltDB
import TiltImport
import Zone0044
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0088

private noncomputable def pk352 : Packet EdenMoment.prices 352 Bundle0044.v0 :=
  witness% EdenMoment.prices 352 Zone44.valid0 Bundle0044.v0
private theorem check352 : test 352 Bundle0044.v0 (EdenMoment.prices 352) pk352.result = true := by decide +kernel
theorem ok352 : Done EdenMoment.prices 352 := ⟨Bundle0044.v0,pk352,check352⟩

private noncomputable def pk353 : Packet EdenMoment.prices 353 Bundle0044.v1 :=
  witness% EdenMoment.prices 353 Zone44.valid1 Bundle0044.v1
private theorem check353 : test 353 Bundle0044.v1 (EdenMoment.prices 353) pk353.result = true := by decide +kernel
theorem ok353 : Done EdenMoment.prices 353 := ⟨Bundle0044.v1,pk353,check353⟩

private noncomputable def pk354 : Packet EdenMoment.prices 354 Bundle0044.v2 :=
  witness% EdenMoment.prices 354 Zone44.valid2 Bundle0044.v2
private theorem check354 : test 354 Bundle0044.v2 (EdenMoment.prices 354) pk354.result = true := by decide +kernel
theorem ok354 : Done EdenMoment.prices 354 := ⟨Bundle0044.v2,pk354,check354⟩

private noncomputable def pk355 : Packet EdenMoment.prices 355 Bundle0044.v3 :=
  witness% EdenMoment.prices 355 Zone44.valid3 Bundle0044.v3
private theorem check355 : test 355 Bundle0044.v3 (EdenMoment.prices 355) pk355.result = true := by decide +kernel
theorem ok355 : Done EdenMoment.prices 355 := ⟨Bundle0044.v3,pk355,check355⟩
theorem ready : Complete prices 352 356 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok352) (EdenMoment.single ok353)) (EdenMoment.merge (EdenMoment.single ok354) (EdenMoment.single ok355)))
end TiltSeg0088
#print axioms TiltSeg0088.ready
