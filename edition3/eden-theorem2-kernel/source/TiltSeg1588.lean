import TiltDB
import TiltImport
import Zone0794
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1588

private noncomputable def pk6352 : Packet EdenMoment.prices 6352 Bundle0794.v0 :=
  witness% EdenMoment.prices 6352 Zone794.valid0 Bundle0794.v0
private theorem check6352 : test 6352 Bundle0794.v0 (EdenMoment.prices 6352) pk6352.result = true := by decide +kernel
theorem ok6352 : Done EdenMoment.prices 6352 := ⟨Bundle0794.v0,pk6352,check6352⟩

private noncomputable def pk6353 : Packet EdenMoment.prices 6353 Bundle0794.v1 :=
  witness% EdenMoment.prices 6353 Zone794.valid1 Bundle0794.v1
private theorem check6353 : test 6353 Bundle0794.v1 (EdenMoment.prices 6353) pk6353.result = true := by decide +kernel
theorem ok6353 : Done EdenMoment.prices 6353 := ⟨Bundle0794.v1,pk6353,check6353⟩

private noncomputable def pk6354 : Packet EdenMoment.prices 6354 Bundle0794.v2 :=
  witness% EdenMoment.prices 6354 Zone794.valid2 Bundle0794.v2
private theorem check6354 : test 6354 Bundle0794.v2 (EdenMoment.prices 6354) pk6354.result = true := by decide +kernel
theorem ok6354 : Done EdenMoment.prices 6354 := ⟨Bundle0794.v2,pk6354,check6354⟩

private noncomputable def pk6355 : Packet EdenMoment.prices 6355 Bundle0794.v3 :=
  witness% EdenMoment.prices 6355 Zone794.valid3 Bundle0794.v3
private theorem check6355 : test 6355 Bundle0794.v3 (EdenMoment.prices 6355) pk6355.result = true := by decide +kernel
theorem ok6355 : Done EdenMoment.prices 6355 := ⟨Bundle0794.v3,pk6355,check6355⟩
theorem ready : Complete prices 6352 6356 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6352) (EdenMoment.single ok6353)) (EdenMoment.merge (EdenMoment.single ok6354) (EdenMoment.single ok6355)))
end TiltSeg1588
#print axioms TiltSeg1588.ready
