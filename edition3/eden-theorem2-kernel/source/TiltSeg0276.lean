import TiltDB
import TiltImport
import Zone0138
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0276

private noncomputable def pk1104 : Packet EdenMoment.prices 1104 Bundle0138.v0 :=
  witness% EdenMoment.prices 1104 Zone138.valid0 Bundle0138.v0
private theorem check1104 : test 1104 Bundle0138.v0 (EdenMoment.prices 1104) pk1104.result = true := by decide +kernel
theorem ok1104 : Done EdenMoment.prices 1104 := ⟨Bundle0138.v0,pk1104,check1104⟩

private noncomputable def pk1105 : Packet EdenMoment.prices 1105 Bundle0138.v1 :=
  witness% EdenMoment.prices 1105 Zone138.valid1 Bundle0138.v1
private theorem check1105 : test 1105 Bundle0138.v1 (EdenMoment.prices 1105) pk1105.result = true := by decide +kernel
theorem ok1105 : Done EdenMoment.prices 1105 := ⟨Bundle0138.v1,pk1105,check1105⟩

private noncomputable def pk1106 : Packet EdenMoment.prices 1106 Bundle0138.v2 :=
  witness% EdenMoment.prices 1106 Zone138.valid2 Bundle0138.v2
private theorem check1106 : test 1106 Bundle0138.v2 (EdenMoment.prices 1106) pk1106.result = true := by decide +kernel
theorem ok1106 : Done EdenMoment.prices 1106 := ⟨Bundle0138.v2,pk1106,check1106⟩

private noncomputable def pk1107 : Packet EdenMoment.prices 1107 Bundle0138.v3 :=
  witness% EdenMoment.prices 1107 Zone138.valid3 Bundle0138.v3
private theorem check1107 : test 1107 Bundle0138.v3 (EdenMoment.prices 1107) pk1107.result = true := by decide +kernel
theorem ok1107 : Done EdenMoment.prices 1107 := ⟨Bundle0138.v3,pk1107,check1107⟩
theorem ready : Complete prices 1104 1108 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1104) (EdenMoment.single ok1105)) (EdenMoment.merge (EdenMoment.single ok1106) (EdenMoment.single ok1107)))
end TiltSeg0276
#print axioms TiltSeg0276.ready
