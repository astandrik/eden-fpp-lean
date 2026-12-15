import TiltDB
import TiltImport
import Zone0213
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0426

private noncomputable def pk1704 : Packet EdenMoment.prices 1704 Bundle0213.v0 :=
  witness% EdenMoment.prices 1704 Zone213.valid0 Bundle0213.v0
private theorem check1704 : test 1704 Bundle0213.v0 (EdenMoment.prices 1704) pk1704.result = true := by decide +kernel
theorem ok1704 : Done EdenMoment.prices 1704 := ⟨Bundle0213.v0,pk1704,check1704⟩

private noncomputable def pk1705 : Packet EdenMoment.prices 1705 Bundle0213.v1 :=
  witness% EdenMoment.prices 1705 Zone213.valid1 Bundle0213.v1
private theorem check1705 : test 1705 Bundle0213.v1 (EdenMoment.prices 1705) pk1705.result = true := by decide +kernel
theorem ok1705 : Done EdenMoment.prices 1705 := ⟨Bundle0213.v1,pk1705,check1705⟩

private noncomputable def pk1706 : Packet EdenMoment.prices 1706 Bundle0213.v2 :=
  witness% EdenMoment.prices 1706 Zone213.valid2 Bundle0213.v2
private theorem check1706 : test 1706 Bundle0213.v2 (EdenMoment.prices 1706) pk1706.result = true := by decide +kernel
theorem ok1706 : Done EdenMoment.prices 1706 := ⟨Bundle0213.v2,pk1706,check1706⟩

private noncomputable def pk1707 : Packet EdenMoment.prices 1707 Bundle0213.v3 :=
  witness% EdenMoment.prices 1707 Zone213.valid3 Bundle0213.v3
private theorem check1707 : test 1707 Bundle0213.v3 (EdenMoment.prices 1707) pk1707.result = true := by decide +kernel
theorem ok1707 : Done EdenMoment.prices 1707 := ⟨Bundle0213.v3,pk1707,check1707⟩
theorem ready : Complete prices 1704 1708 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1704) (EdenMoment.single ok1705)) (EdenMoment.merge (EdenMoment.single ok1706) (EdenMoment.single ok1707)))
end TiltSeg0426
#print axioms TiltSeg0426.ready
