import TiltDB
import TiltImport
import Zone0173
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0346

private noncomputable def pk1384 : Packet EdenMoment.prices 1384 Bundle0173.v0 :=
  witness% EdenMoment.prices 1384 Zone173.valid0 Bundle0173.v0
private theorem check1384 : test 1384 Bundle0173.v0 (EdenMoment.prices 1384) pk1384.result = true := by decide +kernel
theorem ok1384 : Done EdenMoment.prices 1384 := ⟨Bundle0173.v0,pk1384,check1384⟩

private noncomputable def pk1385 : Packet EdenMoment.prices 1385 Bundle0173.v1 :=
  witness% EdenMoment.prices 1385 Zone173.valid1 Bundle0173.v1
private theorem check1385 : test 1385 Bundle0173.v1 (EdenMoment.prices 1385) pk1385.result = true := by decide +kernel
theorem ok1385 : Done EdenMoment.prices 1385 := ⟨Bundle0173.v1,pk1385,check1385⟩

private noncomputable def pk1386 : Packet EdenMoment.prices 1386 Bundle0173.v2 :=
  witness% EdenMoment.prices 1386 Zone173.valid2 Bundle0173.v2
private theorem check1386 : test 1386 Bundle0173.v2 (EdenMoment.prices 1386) pk1386.result = true := by decide +kernel
theorem ok1386 : Done EdenMoment.prices 1386 := ⟨Bundle0173.v2,pk1386,check1386⟩

private noncomputable def pk1387 : Packet EdenMoment.prices 1387 Bundle0173.v3 :=
  witness% EdenMoment.prices 1387 Zone173.valid3 Bundle0173.v3
private theorem check1387 : test 1387 Bundle0173.v3 (EdenMoment.prices 1387) pk1387.result = true := by decide +kernel
theorem ok1387 : Done EdenMoment.prices 1387 := ⟨Bundle0173.v3,pk1387,check1387⟩
theorem ready : Complete prices 1384 1388 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1384) (EdenMoment.single ok1385)) (EdenMoment.merge (EdenMoment.single ok1386) (EdenMoment.single ok1387)))
end TiltSeg0346
#print axioms TiltSeg0346.ready
