import TiltDB
import TiltImport
import Zone0154
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0309

private noncomputable def pk1236 : Packet EdenMoment.prices 1236 Bundle0154.v4 :=
  witness% EdenMoment.prices 1236 Zone154.valid4 Bundle0154.v4
private theorem check1236 : test 1236 Bundle0154.v4 (EdenMoment.prices 1236) pk1236.result = true := by decide +kernel
theorem ok1236 : Done EdenMoment.prices 1236 := ⟨Bundle0154.v4,pk1236,check1236⟩

private noncomputable def pk1237 : Packet EdenMoment.prices 1237 Bundle0154.v5 :=
  witness% EdenMoment.prices 1237 Zone154.valid5 Bundle0154.v5
private theorem check1237 : test 1237 Bundle0154.v5 (EdenMoment.prices 1237) pk1237.result = true := by decide +kernel
theorem ok1237 : Done EdenMoment.prices 1237 := ⟨Bundle0154.v5,pk1237,check1237⟩

private noncomputable def pk1238 : Packet EdenMoment.prices 1238 Bundle0154.v6 :=
  witness% EdenMoment.prices 1238 Zone154.valid6 Bundle0154.v6
private theorem check1238 : test 1238 Bundle0154.v6 (EdenMoment.prices 1238) pk1238.result = true := by decide +kernel
theorem ok1238 : Done EdenMoment.prices 1238 := ⟨Bundle0154.v6,pk1238,check1238⟩

private noncomputable def pk1239 : Packet EdenMoment.prices 1239 Bundle0154.v7 :=
  witness% EdenMoment.prices 1239 Zone154.valid7 Bundle0154.v7
private theorem check1239 : test 1239 Bundle0154.v7 (EdenMoment.prices 1239) pk1239.result = true := by decide +kernel
theorem ok1239 : Done EdenMoment.prices 1239 := ⟨Bundle0154.v7,pk1239,check1239⟩
theorem ready : Complete prices 1236 1240 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1236) (EdenMoment.single ok1237)) (EdenMoment.merge (EdenMoment.single ok1238) (EdenMoment.single ok1239)))
end TiltSeg0309
#print axioms TiltSeg0309.ready
