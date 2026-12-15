import TiltDB
import TiltImport
import Zone0171
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0342

private noncomputable def pk1368 : Packet EdenMoment.prices 1368 Bundle0171.v0 :=
  witness% EdenMoment.prices 1368 Zone171.valid0 Bundle0171.v0
private theorem check1368 : test 1368 Bundle0171.v0 (EdenMoment.prices 1368) pk1368.result = true := by decide +kernel
theorem ok1368 : Done EdenMoment.prices 1368 := ⟨Bundle0171.v0,pk1368,check1368⟩

private noncomputable def pk1369 : Packet EdenMoment.prices 1369 Bundle0171.v1 :=
  witness% EdenMoment.prices 1369 Zone171.valid1 Bundle0171.v1
private theorem check1369 : test 1369 Bundle0171.v1 (EdenMoment.prices 1369) pk1369.result = true := by decide +kernel
theorem ok1369 : Done EdenMoment.prices 1369 := ⟨Bundle0171.v1,pk1369,check1369⟩

private noncomputable def pk1370 : Packet EdenMoment.prices 1370 Bundle0171.v2 :=
  witness% EdenMoment.prices 1370 Zone171.valid2 Bundle0171.v2
private theorem check1370 : test 1370 Bundle0171.v2 (EdenMoment.prices 1370) pk1370.result = true := by decide +kernel
theorem ok1370 : Done EdenMoment.prices 1370 := ⟨Bundle0171.v2,pk1370,check1370⟩

private noncomputable def pk1371 : Packet EdenMoment.prices 1371 Bundle0171.v3 :=
  witness% EdenMoment.prices 1371 Zone171.valid3 Bundle0171.v3
private theorem check1371 : test 1371 Bundle0171.v3 (EdenMoment.prices 1371) pk1371.result = true := by decide +kernel
theorem ok1371 : Done EdenMoment.prices 1371 := ⟨Bundle0171.v3,pk1371,check1371⟩
theorem ready : Complete prices 1368 1372 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1368) (EdenMoment.single ok1369)) (EdenMoment.merge (EdenMoment.single ok1370) (EdenMoment.single ok1371)))
end TiltSeg0342
#print axioms TiltSeg0342.ready
