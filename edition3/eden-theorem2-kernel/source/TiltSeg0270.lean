import TiltDB
import TiltImport
import Zone0135
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0270

private noncomputable def pk1080 : Packet EdenMoment.prices 1080 Bundle0135.v0 :=
  witness% EdenMoment.prices 1080 Zone135.valid0 Bundle0135.v0
private theorem check1080 : test 1080 Bundle0135.v0 (EdenMoment.prices 1080) pk1080.result = true := by decide +kernel
theorem ok1080 : Done EdenMoment.prices 1080 := ⟨Bundle0135.v0,pk1080,check1080⟩

private noncomputable def pk1081 : Packet EdenMoment.prices 1081 Bundle0135.v1 :=
  witness% EdenMoment.prices 1081 Zone135.valid1 Bundle0135.v1
private theorem check1081 : test 1081 Bundle0135.v1 (EdenMoment.prices 1081) pk1081.result = true := by decide +kernel
theorem ok1081 : Done EdenMoment.prices 1081 := ⟨Bundle0135.v1,pk1081,check1081⟩

private noncomputable def pk1082 : Packet EdenMoment.prices 1082 Bundle0135.v2 :=
  witness% EdenMoment.prices 1082 Zone135.valid2 Bundle0135.v2
private theorem check1082 : test 1082 Bundle0135.v2 (EdenMoment.prices 1082) pk1082.result = true := by decide +kernel
theorem ok1082 : Done EdenMoment.prices 1082 := ⟨Bundle0135.v2,pk1082,check1082⟩

private noncomputable def pk1083 : Packet EdenMoment.prices 1083 Bundle0135.v3 :=
  witness% EdenMoment.prices 1083 Zone135.valid3 Bundle0135.v3
private theorem check1083 : test 1083 Bundle0135.v3 (EdenMoment.prices 1083) pk1083.result = true := by decide +kernel
theorem ok1083 : Done EdenMoment.prices 1083 := ⟨Bundle0135.v3,pk1083,check1083⟩
theorem ready : Complete prices 1080 1084 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1080) (EdenMoment.single ok1081)) (EdenMoment.merge (EdenMoment.single ok1082) (EdenMoment.single ok1083)))
end TiltSeg0270
#print axioms TiltSeg0270.ready
