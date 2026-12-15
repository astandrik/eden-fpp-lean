import TiltDB
import TiltImport
import Zone0157
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0315

private noncomputable def pk1260 : Packet EdenMoment.prices 1260 Bundle0157.v4 :=
  witness% EdenMoment.prices 1260 Zone157.valid4 Bundle0157.v4
private theorem check1260 : test 1260 Bundle0157.v4 (EdenMoment.prices 1260) pk1260.result = true := by decide +kernel
theorem ok1260 : Done EdenMoment.prices 1260 := ⟨Bundle0157.v4,pk1260,check1260⟩

private noncomputable def pk1261 : Packet EdenMoment.prices 1261 Bundle0157.v5 :=
  witness% EdenMoment.prices 1261 Zone157.valid5 Bundle0157.v5
private theorem check1261 : test 1261 Bundle0157.v5 (EdenMoment.prices 1261) pk1261.result = true := by decide +kernel
theorem ok1261 : Done EdenMoment.prices 1261 := ⟨Bundle0157.v5,pk1261,check1261⟩

private noncomputable def pk1262 : Packet EdenMoment.prices 1262 Bundle0157.v6 :=
  witness% EdenMoment.prices 1262 Zone157.valid6 Bundle0157.v6
private theorem check1262 : test 1262 Bundle0157.v6 (EdenMoment.prices 1262) pk1262.result = true := by decide +kernel
theorem ok1262 : Done EdenMoment.prices 1262 := ⟨Bundle0157.v6,pk1262,check1262⟩

private noncomputable def pk1263 : Packet EdenMoment.prices 1263 Bundle0157.v7 :=
  witness% EdenMoment.prices 1263 Zone157.valid7 Bundle0157.v7
private theorem check1263 : test 1263 Bundle0157.v7 (EdenMoment.prices 1263) pk1263.result = true := by decide +kernel
theorem ok1263 : Done EdenMoment.prices 1263 := ⟨Bundle0157.v7,pk1263,check1263⟩
theorem ready : Complete prices 1260 1264 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1260) (EdenMoment.single ok1261)) (EdenMoment.merge (EdenMoment.single ok1262) (EdenMoment.single ok1263)))
end TiltSeg0315
#print axioms TiltSeg0315.ready
