import TiltDB
import TiltImport
import Zone0197
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0394

private noncomputable def pk1576 : Packet EdenMoment.prices 1576 Bundle0197.v0 :=
  witness% EdenMoment.prices 1576 Zone197.valid0 Bundle0197.v0
private theorem check1576 : test 1576 Bundle0197.v0 (EdenMoment.prices 1576) pk1576.result = true := by decide +kernel
theorem ok1576 : Done EdenMoment.prices 1576 := ⟨Bundle0197.v0,pk1576,check1576⟩

private noncomputable def pk1577 : Packet EdenMoment.prices 1577 Bundle0197.v1 :=
  witness% EdenMoment.prices 1577 Zone197.valid1 Bundle0197.v1
private theorem check1577 : test 1577 Bundle0197.v1 (EdenMoment.prices 1577) pk1577.result = true := by decide +kernel
theorem ok1577 : Done EdenMoment.prices 1577 := ⟨Bundle0197.v1,pk1577,check1577⟩

private noncomputable def pk1578 : Packet EdenMoment.prices 1578 Bundle0197.v2 :=
  witness% EdenMoment.prices 1578 Zone197.valid2 Bundle0197.v2
private theorem check1578 : test 1578 Bundle0197.v2 (EdenMoment.prices 1578) pk1578.result = true := by decide +kernel
theorem ok1578 : Done EdenMoment.prices 1578 := ⟨Bundle0197.v2,pk1578,check1578⟩

private noncomputable def pk1579 : Packet EdenMoment.prices 1579 Bundle0197.v3 :=
  witness% EdenMoment.prices 1579 Zone197.valid3 Bundle0197.v3
private theorem check1579 : test 1579 Bundle0197.v3 (EdenMoment.prices 1579) pk1579.result = true := by decide +kernel
theorem ok1579 : Done EdenMoment.prices 1579 := ⟨Bundle0197.v3,pk1579,check1579⟩
theorem ready : Complete prices 1576 1580 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1576) (EdenMoment.single ok1577)) (EdenMoment.merge (EdenMoment.single ok1578) (EdenMoment.single ok1579)))
end TiltSeg0394
#print axioms TiltSeg0394.ready
