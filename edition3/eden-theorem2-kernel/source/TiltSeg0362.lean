import TiltDB
import TiltImport
import Zone0181
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0362

private noncomputable def pk1448 : Packet EdenMoment.prices 1448 Bundle0181.v0 :=
  witness% EdenMoment.prices 1448 Zone181.valid0 Bundle0181.v0
private theorem check1448 : test 1448 Bundle0181.v0 (EdenMoment.prices 1448) pk1448.result = true := by decide +kernel
theorem ok1448 : Done EdenMoment.prices 1448 := ⟨Bundle0181.v0,pk1448,check1448⟩

private noncomputable def pk1449 : Packet EdenMoment.prices 1449 Bundle0181.v1 :=
  witness% EdenMoment.prices 1449 Zone181.valid1 Bundle0181.v1
private theorem check1449 : test 1449 Bundle0181.v1 (EdenMoment.prices 1449) pk1449.result = true := by decide +kernel
theorem ok1449 : Done EdenMoment.prices 1449 := ⟨Bundle0181.v1,pk1449,check1449⟩

private noncomputable def pk1450 : Packet EdenMoment.prices 1450 Bundle0181.v2 :=
  witness% EdenMoment.prices 1450 Zone181.valid2 Bundle0181.v2
private theorem check1450 : test 1450 Bundle0181.v2 (EdenMoment.prices 1450) pk1450.result = true := by decide +kernel
theorem ok1450 : Done EdenMoment.prices 1450 := ⟨Bundle0181.v2,pk1450,check1450⟩

private noncomputable def pk1451 : Packet EdenMoment.prices 1451 Bundle0181.v3 :=
  witness% EdenMoment.prices 1451 Zone181.valid3 Bundle0181.v3
private theorem check1451 : test 1451 Bundle0181.v3 (EdenMoment.prices 1451) pk1451.result = true := by decide +kernel
theorem ok1451 : Done EdenMoment.prices 1451 := ⟨Bundle0181.v3,pk1451,check1451⟩
theorem ready : Complete prices 1448 1452 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1448) (EdenMoment.single ok1449)) (EdenMoment.merge (EdenMoment.single ok1450) (EdenMoment.single ok1451)))
end TiltSeg0362
#print axioms TiltSeg0362.ready
