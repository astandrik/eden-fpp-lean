import TiltDB
import TiltImport
import Zone0143
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0286

private noncomputable def pk1144 : Packet EdenMoment.prices 1144 Bundle0143.v0 :=
  witness% EdenMoment.prices 1144 Zone143.valid0 Bundle0143.v0
private theorem check1144 : test 1144 Bundle0143.v0 (EdenMoment.prices 1144) pk1144.result = true := by decide +kernel
theorem ok1144 : Done EdenMoment.prices 1144 := ⟨Bundle0143.v0,pk1144,check1144⟩

private noncomputable def pk1145 : Packet EdenMoment.prices 1145 Bundle0143.v1 :=
  witness% EdenMoment.prices 1145 Zone143.valid1 Bundle0143.v1
private theorem check1145 : test 1145 Bundle0143.v1 (EdenMoment.prices 1145) pk1145.result = true := by decide +kernel
theorem ok1145 : Done EdenMoment.prices 1145 := ⟨Bundle0143.v1,pk1145,check1145⟩

private noncomputable def pk1146 : Packet EdenMoment.prices 1146 Bundle0143.v2 :=
  witness% EdenMoment.prices 1146 Zone143.valid2 Bundle0143.v2
private theorem check1146 : test 1146 Bundle0143.v2 (EdenMoment.prices 1146) pk1146.result = true := by decide +kernel
theorem ok1146 : Done EdenMoment.prices 1146 := ⟨Bundle0143.v2,pk1146,check1146⟩

private noncomputable def pk1147 : Packet EdenMoment.prices 1147 Bundle0143.v3 :=
  witness% EdenMoment.prices 1147 Zone143.valid3 Bundle0143.v3
private theorem check1147 : test 1147 Bundle0143.v3 (EdenMoment.prices 1147) pk1147.result = true := by decide +kernel
theorem ok1147 : Done EdenMoment.prices 1147 := ⟨Bundle0143.v3,pk1147,check1147⟩
theorem ready : Complete prices 1144 1148 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1144) (EdenMoment.single ok1145)) (EdenMoment.merge (EdenMoment.single ok1146) (EdenMoment.single ok1147)))
end TiltSeg0286
#print axioms TiltSeg0286.ready
