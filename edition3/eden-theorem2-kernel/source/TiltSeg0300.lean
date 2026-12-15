import TiltDB
import TiltImport
import Zone0150
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0300

private noncomputable def pk1200 : Packet EdenMoment.prices 1200 Bundle0150.v0 :=
  witness% EdenMoment.prices 1200 Zone150.valid0 Bundle0150.v0
private theorem check1200 : test 1200 Bundle0150.v0 (EdenMoment.prices 1200) pk1200.result = true := by decide +kernel
theorem ok1200 : Done EdenMoment.prices 1200 := ⟨Bundle0150.v0,pk1200,check1200⟩

private noncomputable def pk1201 : Packet EdenMoment.prices 1201 Bundle0150.v1 :=
  witness% EdenMoment.prices 1201 Zone150.valid1 Bundle0150.v1
private theorem check1201 : test 1201 Bundle0150.v1 (EdenMoment.prices 1201) pk1201.result = true := by decide +kernel
theorem ok1201 : Done EdenMoment.prices 1201 := ⟨Bundle0150.v1,pk1201,check1201⟩

private noncomputable def pk1202 : Packet EdenMoment.prices 1202 Bundle0150.v2 :=
  witness% EdenMoment.prices 1202 Zone150.valid2 Bundle0150.v2
private theorem check1202 : test 1202 Bundle0150.v2 (EdenMoment.prices 1202) pk1202.result = true := by decide +kernel
theorem ok1202 : Done EdenMoment.prices 1202 := ⟨Bundle0150.v2,pk1202,check1202⟩

private noncomputable def pk1203 : Packet EdenMoment.prices 1203 Bundle0150.v3 :=
  witness% EdenMoment.prices 1203 Zone150.valid3 Bundle0150.v3
private theorem check1203 : test 1203 Bundle0150.v3 (EdenMoment.prices 1203) pk1203.result = true := by decide +kernel
theorem ok1203 : Done EdenMoment.prices 1203 := ⟨Bundle0150.v3,pk1203,check1203⟩
theorem ready : Complete prices 1200 1204 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1200) (EdenMoment.single ok1201)) (EdenMoment.merge (EdenMoment.single ok1202) (EdenMoment.single ok1203)))
end TiltSeg0300
#print axioms TiltSeg0300.ready
