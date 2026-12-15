import TiltDB
import TiltImport
import Zone0693
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1386

private noncomputable def pk5544 : Packet EdenMoment.prices 5544 Bundle0693.v0 :=
  witness% EdenMoment.prices 5544 Zone693.valid0 Bundle0693.v0
private theorem check5544 : test 5544 Bundle0693.v0 (EdenMoment.prices 5544) pk5544.result = true := by decide +kernel
theorem ok5544 : Done EdenMoment.prices 5544 := ⟨Bundle0693.v0,pk5544,check5544⟩

private noncomputable def pk5545 : Packet EdenMoment.prices 5545 Bundle0693.v1 :=
  witness% EdenMoment.prices 5545 Zone693.valid1 Bundle0693.v1
private theorem check5545 : test 5545 Bundle0693.v1 (EdenMoment.prices 5545) pk5545.result = true := by decide +kernel
theorem ok5545 : Done EdenMoment.prices 5545 := ⟨Bundle0693.v1,pk5545,check5545⟩

private noncomputable def pk5546 : Packet EdenMoment.prices 5546 Bundle0693.v2 :=
  witness% EdenMoment.prices 5546 Zone693.valid2 Bundle0693.v2
private theorem check5546 : test 5546 Bundle0693.v2 (EdenMoment.prices 5546) pk5546.result = true := by decide +kernel
theorem ok5546 : Done EdenMoment.prices 5546 := ⟨Bundle0693.v2,pk5546,check5546⟩

private noncomputable def pk5547 : Packet EdenMoment.prices 5547 Bundle0693.v3 :=
  witness% EdenMoment.prices 5547 Zone693.valid3 Bundle0693.v3
private theorem check5547 : test 5547 Bundle0693.v3 (EdenMoment.prices 5547) pk5547.result = true := by decide +kernel
theorem ok5547 : Done EdenMoment.prices 5547 := ⟨Bundle0693.v3,pk5547,check5547⟩
theorem ready : Complete prices 5544 5548 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5544) (EdenMoment.single ok5545)) (EdenMoment.merge (EdenMoment.single ok5546) (EdenMoment.single ok5547)))
end TiltSeg1386
#print axioms TiltSeg1386.ready
