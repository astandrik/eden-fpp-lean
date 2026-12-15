import TiltDB
import TiltImport
import Zone0726
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1452

private noncomputable def pk5808 : Packet EdenMoment.prices 5808 Bundle0726.v0 :=
  witness% EdenMoment.prices 5808 Zone726.valid0 Bundle0726.v0
private theorem check5808 : test 5808 Bundle0726.v0 (EdenMoment.prices 5808) pk5808.result = true := by decide +kernel
theorem ok5808 : Done EdenMoment.prices 5808 := ⟨Bundle0726.v0,pk5808,check5808⟩

private noncomputable def pk5809 : Packet EdenMoment.prices 5809 Bundle0726.v1 :=
  witness% EdenMoment.prices 5809 Zone726.valid1 Bundle0726.v1
private theorem check5809 : test 5809 Bundle0726.v1 (EdenMoment.prices 5809) pk5809.result = true := by decide +kernel
theorem ok5809 : Done EdenMoment.prices 5809 := ⟨Bundle0726.v1,pk5809,check5809⟩

private noncomputable def pk5810 : Packet EdenMoment.prices 5810 Bundle0726.v2 :=
  witness% EdenMoment.prices 5810 Zone726.valid2 Bundle0726.v2
private theorem check5810 : test 5810 Bundle0726.v2 (EdenMoment.prices 5810) pk5810.result = true := by decide +kernel
theorem ok5810 : Done EdenMoment.prices 5810 := ⟨Bundle0726.v2,pk5810,check5810⟩

private noncomputable def pk5811 : Packet EdenMoment.prices 5811 Bundle0726.v3 :=
  witness% EdenMoment.prices 5811 Zone726.valid3 Bundle0726.v3
private theorem check5811 : test 5811 Bundle0726.v3 (EdenMoment.prices 5811) pk5811.result = true := by decide +kernel
theorem ok5811 : Done EdenMoment.prices 5811 := ⟨Bundle0726.v3,pk5811,check5811⟩
theorem ready : Complete prices 5808 5812 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5808) (EdenMoment.single ok5809)) (EdenMoment.merge (EdenMoment.single ok5810) (EdenMoment.single ok5811)))
end TiltSeg1452
#print axioms TiltSeg1452.ready
