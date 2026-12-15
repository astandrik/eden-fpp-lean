import TiltDB
import TiltImport
import Zone0151
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0302

private noncomputable def pk1208 : Packet EdenMoment.prices 1208 Bundle0151.v0 :=
  witness% EdenMoment.prices 1208 Zone151.valid0 Bundle0151.v0
private theorem check1208 : test 1208 Bundle0151.v0 (EdenMoment.prices 1208) pk1208.result = true := by decide +kernel
theorem ok1208 : Done EdenMoment.prices 1208 := ⟨Bundle0151.v0,pk1208,check1208⟩

private noncomputable def pk1209 : Packet EdenMoment.prices 1209 Bundle0151.v1 :=
  witness% EdenMoment.prices 1209 Zone151.valid1 Bundle0151.v1
private theorem check1209 : test 1209 Bundle0151.v1 (EdenMoment.prices 1209) pk1209.result = true := by decide +kernel
theorem ok1209 : Done EdenMoment.prices 1209 := ⟨Bundle0151.v1,pk1209,check1209⟩

private noncomputable def pk1210 : Packet EdenMoment.prices 1210 Bundle0151.v2 :=
  witness% EdenMoment.prices 1210 Zone151.valid2 Bundle0151.v2
private theorem check1210 : test 1210 Bundle0151.v2 (EdenMoment.prices 1210) pk1210.result = true := by decide +kernel
theorem ok1210 : Done EdenMoment.prices 1210 := ⟨Bundle0151.v2,pk1210,check1210⟩

private noncomputable def pk1211 : Packet EdenMoment.prices 1211 Bundle0151.v3 :=
  witness% EdenMoment.prices 1211 Zone151.valid3 Bundle0151.v3
private theorem check1211 : test 1211 Bundle0151.v3 (EdenMoment.prices 1211) pk1211.result = true := by decide +kernel
theorem ok1211 : Done EdenMoment.prices 1211 := ⟨Bundle0151.v3,pk1211,check1211⟩
theorem ready : Complete prices 1208 1212 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1208) (EdenMoment.single ok1209)) (EdenMoment.merge (EdenMoment.single ok1210) (EdenMoment.single ok1211)))
end TiltSeg0302
#print axioms TiltSeg0302.ready
