import TiltDB
import TiltImport
import Zone0192
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0384

private noncomputable def pk1536 : Packet EdenMoment.prices 1536 Bundle0192.v0 :=
  witness% EdenMoment.prices 1536 Zone192.valid0 Bundle0192.v0
private theorem check1536 : test 1536 Bundle0192.v0 (EdenMoment.prices 1536) pk1536.result = true := by decide +kernel
theorem ok1536 : Done EdenMoment.prices 1536 := ⟨Bundle0192.v0,pk1536,check1536⟩

private noncomputable def pk1537 : Packet EdenMoment.prices 1537 Bundle0192.v1 :=
  witness% EdenMoment.prices 1537 Zone192.valid1 Bundle0192.v1
private theorem check1537 : test 1537 Bundle0192.v1 (EdenMoment.prices 1537) pk1537.result = true := by decide +kernel
theorem ok1537 : Done EdenMoment.prices 1537 := ⟨Bundle0192.v1,pk1537,check1537⟩

private noncomputable def pk1538 : Packet EdenMoment.prices 1538 Bundle0192.v2 :=
  witness% EdenMoment.prices 1538 Zone192.valid2 Bundle0192.v2
private theorem check1538 : test 1538 Bundle0192.v2 (EdenMoment.prices 1538) pk1538.result = true := by decide +kernel
theorem ok1538 : Done EdenMoment.prices 1538 := ⟨Bundle0192.v2,pk1538,check1538⟩

private noncomputable def pk1539 : Packet EdenMoment.prices 1539 Bundle0192.v3 :=
  witness% EdenMoment.prices 1539 Zone192.valid3 Bundle0192.v3
private theorem check1539 : test 1539 Bundle0192.v3 (EdenMoment.prices 1539) pk1539.result = true := by decide +kernel
theorem ok1539 : Done EdenMoment.prices 1539 := ⟨Bundle0192.v3,pk1539,check1539⟩
theorem ready : Complete prices 1536 1540 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1536) (EdenMoment.single ok1537)) (EdenMoment.merge (EdenMoment.single ok1538) (EdenMoment.single ok1539)))
end TiltSeg0384
#print axioms TiltSeg0384.ready
