import TiltDB
import TiltImport
import Zone0760
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1520

private noncomputable def pk6080 : Packet EdenMoment.prices 6080 Bundle0760.v0 :=
  witness% EdenMoment.prices 6080 Zone760.valid0 Bundle0760.v0
private theorem check6080 : test 6080 Bundle0760.v0 (EdenMoment.prices 6080) pk6080.result = true := by decide +kernel
theorem ok6080 : Done EdenMoment.prices 6080 := ⟨Bundle0760.v0,pk6080,check6080⟩

private noncomputable def pk6081 : Packet EdenMoment.prices 6081 Bundle0760.v1 :=
  witness% EdenMoment.prices 6081 Zone760.valid1 Bundle0760.v1
private theorem check6081 : test 6081 Bundle0760.v1 (EdenMoment.prices 6081) pk6081.result = true := by decide +kernel
theorem ok6081 : Done EdenMoment.prices 6081 := ⟨Bundle0760.v1,pk6081,check6081⟩

private noncomputable def pk6082 : Packet EdenMoment.prices 6082 Bundle0760.v2 :=
  witness% EdenMoment.prices 6082 Zone760.valid2 Bundle0760.v2
private theorem check6082 : test 6082 Bundle0760.v2 (EdenMoment.prices 6082) pk6082.result = true := by decide +kernel
theorem ok6082 : Done EdenMoment.prices 6082 := ⟨Bundle0760.v2,pk6082,check6082⟩

private noncomputable def pk6083 : Packet EdenMoment.prices 6083 Bundle0760.v3 :=
  witness% EdenMoment.prices 6083 Zone760.valid3 Bundle0760.v3
private theorem check6083 : test 6083 Bundle0760.v3 (EdenMoment.prices 6083) pk6083.result = true := by decide +kernel
theorem ok6083 : Done EdenMoment.prices 6083 := ⟨Bundle0760.v3,pk6083,check6083⟩
theorem ready : Complete prices 6080 6084 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6080) (EdenMoment.single ok6081)) (EdenMoment.merge (EdenMoment.single ok6082) (EdenMoment.single ok6083)))
end TiltSeg1520
#print axioms TiltSeg1520.ready
