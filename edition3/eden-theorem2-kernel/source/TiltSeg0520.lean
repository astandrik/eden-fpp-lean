import TiltDB
import TiltImport
import Zone0260
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0520

private noncomputable def pk2080 : Packet EdenMoment.prices 2080 Bundle0260.v0 :=
  witness% EdenMoment.prices 2080 Zone260.valid0 Bundle0260.v0
private theorem check2080 : test 2080 Bundle0260.v0 (EdenMoment.prices 2080) pk2080.result = true := by decide +kernel
theorem ok2080 : Done EdenMoment.prices 2080 := ⟨Bundle0260.v0,pk2080,check2080⟩

private noncomputable def pk2081 : Packet EdenMoment.prices 2081 Bundle0260.v1 :=
  witness% EdenMoment.prices 2081 Zone260.valid1 Bundle0260.v1
private theorem check2081 : test 2081 Bundle0260.v1 (EdenMoment.prices 2081) pk2081.result = true := by decide +kernel
theorem ok2081 : Done EdenMoment.prices 2081 := ⟨Bundle0260.v1,pk2081,check2081⟩

private noncomputable def pk2082 : Packet EdenMoment.prices 2082 Bundle0260.v2 :=
  witness% EdenMoment.prices 2082 Zone260.valid2 Bundle0260.v2
private theorem check2082 : test 2082 Bundle0260.v2 (EdenMoment.prices 2082) pk2082.result = true := by decide +kernel
theorem ok2082 : Done EdenMoment.prices 2082 := ⟨Bundle0260.v2,pk2082,check2082⟩

private noncomputable def pk2083 : Packet EdenMoment.prices 2083 Bundle0260.v3 :=
  witness% EdenMoment.prices 2083 Zone260.valid3 Bundle0260.v3
private theorem check2083 : test 2083 Bundle0260.v3 (EdenMoment.prices 2083) pk2083.result = true := by decide +kernel
theorem ok2083 : Done EdenMoment.prices 2083 := ⟨Bundle0260.v3,pk2083,check2083⟩
theorem ready : Complete prices 2080 2084 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2080) (EdenMoment.single ok2081)) (EdenMoment.merge (EdenMoment.single ok2082) (EdenMoment.single ok2083)))
end TiltSeg0520
#print axioms TiltSeg0520.ready
