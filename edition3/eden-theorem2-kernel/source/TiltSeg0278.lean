import TiltDB
import TiltImport
import Zone0139
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0278

private noncomputable def pk1112 : Packet EdenMoment.prices 1112 Bundle0139.v0 :=
  witness% EdenMoment.prices 1112 Zone139.valid0 Bundle0139.v0
private theorem check1112 : test 1112 Bundle0139.v0 (EdenMoment.prices 1112) pk1112.result = true := by decide +kernel
theorem ok1112 : Done EdenMoment.prices 1112 := ⟨Bundle0139.v0,pk1112,check1112⟩

private noncomputable def pk1113 : Packet EdenMoment.prices 1113 Bundle0139.v1 :=
  witness% EdenMoment.prices 1113 Zone139.valid1 Bundle0139.v1
private theorem check1113 : test 1113 Bundle0139.v1 (EdenMoment.prices 1113) pk1113.result = true := by decide +kernel
theorem ok1113 : Done EdenMoment.prices 1113 := ⟨Bundle0139.v1,pk1113,check1113⟩

private noncomputable def pk1114 : Packet EdenMoment.prices 1114 Bundle0139.v2 :=
  witness% EdenMoment.prices 1114 Zone139.valid2 Bundle0139.v2
private theorem check1114 : test 1114 Bundle0139.v2 (EdenMoment.prices 1114) pk1114.result = true := by decide +kernel
theorem ok1114 : Done EdenMoment.prices 1114 := ⟨Bundle0139.v2,pk1114,check1114⟩

private noncomputable def pk1115 : Packet EdenMoment.prices 1115 Bundle0139.v3 :=
  witness% EdenMoment.prices 1115 Zone139.valid3 Bundle0139.v3
private theorem check1115 : test 1115 Bundle0139.v3 (EdenMoment.prices 1115) pk1115.result = true := by decide +kernel
theorem ok1115 : Done EdenMoment.prices 1115 := ⟨Bundle0139.v3,pk1115,check1115⟩
theorem ready : Complete prices 1112 1116 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1112) (EdenMoment.single ok1113)) (EdenMoment.merge (EdenMoment.single ok1114) (EdenMoment.single ok1115)))
end TiltSeg0278
#print axioms TiltSeg0278.ready
