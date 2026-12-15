import TiltDB
import TiltImport
import Zone0510
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1020

private noncomputable def pk4080 : Packet EdenMoment.prices 4080 Bundle0510.v0 :=
  witness% EdenMoment.prices 4080 Zone510.valid0 Bundle0510.v0
private theorem check4080 : test 4080 Bundle0510.v0 (EdenMoment.prices 4080) pk4080.result = true := by decide +kernel
theorem ok4080 : Done EdenMoment.prices 4080 := ⟨Bundle0510.v0,pk4080,check4080⟩

private noncomputable def pk4081 : Packet EdenMoment.prices 4081 Bundle0510.v1 :=
  witness% EdenMoment.prices 4081 Zone510.valid1 Bundle0510.v1
private theorem check4081 : test 4081 Bundle0510.v1 (EdenMoment.prices 4081) pk4081.result = true := by decide +kernel
theorem ok4081 : Done EdenMoment.prices 4081 := ⟨Bundle0510.v1,pk4081,check4081⟩

private noncomputable def pk4082 : Packet EdenMoment.prices 4082 Bundle0510.v2 :=
  witness% EdenMoment.prices 4082 Zone510.valid2 Bundle0510.v2
private theorem check4082 : test 4082 Bundle0510.v2 (EdenMoment.prices 4082) pk4082.result = true := by decide +kernel
theorem ok4082 : Done EdenMoment.prices 4082 := ⟨Bundle0510.v2,pk4082,check4082⟩

private noncomputable def pk4083 : Packet EdenMoment.prices 4083 Bundle0510.v3 :=
  witness% EdenMoment.prices 4083 Zone510.valid3 Bundle0510.v3
private theorem check4083 : test 4083 Bundle0510.v3 (EdenMoment.prices 4083) pk4083.result = true := by decide +kernel
theorem ok4083 : Done EdenMoment.prices 4083 := ⟨Bundle0510.v3,pk4083,check4083⟩
theorem ready : Complete prices 4080 4084 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4080) (EdenMoment.single ok4081)) (EdenMoment.merge (EdenMoment.single ok4082) (EdenMoment.single ok4083)))
end TiltSeg1020
#print axioms TiltSeg1020.ready
