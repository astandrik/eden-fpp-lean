import TiltDB
import TiltImport
import Zone0189
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0378

private noncomputable def pk1512 : Packet EdenMoment.prices 1512 Bundle0189.v0 :=
  witness% EdenMoment.prices 1512 Zone189.valid0 Bundle0189.v0
private theorem check1512 : test 1512 Bundle0189.v0 (EdenMoment.prices 1512) pk1512.result = true := by decide +kernel
theorem ok1512 : Done EdenMoment.prices 1512 := ⟨Bundle0189.v0,pk1512,check1512⟩

private noncomputable def pk1513 : Packet EdenMoment.prices 1513 Bundle0189.v1 :=
  witness% EdenMoment.prices 1513 Zone189.valid1 Bundle0189.v1
private theorem check1513 : test 1513 Bundle0189.v1 (EdenMoment.prices 1513) pk1513.result = true := by decide +kernel
theorem ok1513 : Done EdenMoment.prices 1513 := ⟨Bundle0189.v1,pk1513,check1513⟩

private noncomputable def pk1514 : Packet EdenMoment.prices 1514 Bundle0189.v2 :=
  witness% EdenMoment.prices 1514 Zone189.valid2 Bundle0189.v2
private theorem check1514 : test 1514 Bundle0189.v2 (EdenMoment.prices 1514) pk1514.result = true := by decide +kernel
theorem ok1514 : Done EdenMoment.prices 1514 := ⟨Bundle0189.v2,pk1514,check1514⟩

private noncomputable def pk1515 : Packet EdenMoment.prices 1515 Bundle0189.v3 :=
  witness% EdenMoment.prices 1515 Zone189.valid3 Bundle0189.v3
private theorem check1515 : test 1515 Bundle0189.v3 (EdenMoment.prices 1515) pk1515.result = true := by decide +kernel
theorem ok1515 : Done EdenMoment.prices 1515 := ⟨Bundle0189.v3,pk1515,check1515⟩
theorem ready : Complete prices 1512 1516 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1512) (EdenMoment.single ok1513)) (EdenMoment.merge (EdenMoment.single ok1514) (EdenMoment.single ok1515)))
end TiltSeg0378
#print axioms TiltSeg0378.ready
