import TiltDB
import TiltImport
import Zone0193
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0386

private noncomputable def pk1544 : Packet EdenMoment.prices 1544 Bundle0193.v0 :=
  witness% EdenMoment.prices 1544 Zone193.valid0 Bundle0193.v0
private theorem check1544 : test 1544 Bundle0193.v0 (EdenMoment.prices 1544) pk1544.result = true := by decide +kernel
theorem ok1544 : Done EdenMoment.prices 1544 := ⟨Bundle0193.v0,pk1544,check1544⟩

private noncomputable def pk1545 : Packet EdenMoment.prices 1545 Bundle0193.v1 :=
  witness% EdenMoment.prices 1545 Zone193.valid1 Bundle0193.v1
private theorem check1545 : test 1545 Bundle0193.v1 (EdenMoment.prices 1545) pk1545.result = true := by decide +kernel
theorem ok1545 : Done EdenMoment.prices 1545 := ⟨Bundle0193.v1,pk1545,check1545⟩

private noncomputable def pk1546 : Packet EdenMoment.prices 1546 Bundle0193.v2 :=
  witness% EdenMoment.prices 1546 Zone193.valid2 Bundle0193.v2
private theorem check1546 : test 1546 Bundle0193.v2 (EdenMoment.prices 1546) pk1546.result = true := by decide +kernel
theorem ok1546 : Done EdenMoment.prices 1546 := ⟨Bundle0193.v2,pk1546,check1546⟩

private noncomputable def pk1547 : Packet EdenMoment.prices 1547 Bundle0193.v3 :=
  witness% EdenMoment.prices 1547 Zone193.valid3 Bundle0193.v3
private theorem check1547 : test 1547 Bundle0193.v3 (EdenMoment.prices 1547) pk1547.result = true := by decide +kernel
theorem ok1547 : Done EdenMoment.prices 1547 := ⟨Bundle0193.v3,pk1547,check1547⟩
theorem ready : Complete prices 1544 1548 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1544) (EdenMoment.single ok1545)) (EdenMoment.merge (EdenMoment.single ok1546) (EdenMoment.single ok1547)))
end TiltSeg0386
#print axioms TiltSeg0386.ready
