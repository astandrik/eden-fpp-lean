import TiltDB
import TiltImport
import Zone0151
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0303

private noncomputable def pk1212 : Packet EdenMoment.prices 1212 Bundle0151.v4 :=
  witness% EdenMoment.prices 1212 Zone151.valid4 Bundle0151.v4
private theorem check1212 : test 1212 Bundle0151.v4 (EdenMoment.prices 1212) pk1212.result = true := by decide +kernel
theorem ok1212 : Done EdenMoment.prices 1212 := ⟨Bundle0151.v4,pk1212,check1212⟩

private noncomputable def pk1213 : Packet EdenMoment.prices 1213 Bundle0151.v5 :=
  witness% EdenMoment.prices 1213 Zone151.valid5 Bundle0151.v5
private theorem check1213 : test 1213 Bundle0151.v5 (EdenMoment.prices 1213) pk1213.result = true := by decide +kernel
theorem ok1213 : Done EdenMoment.prices 1213 := ⟨Bundle0151.v5,pk1213,check1213⟩

private noncomputable def pk1214 : Packet EdenMoment.prices 1214 Bundle0151.v6 :=
  witness% EdenMoment.prices 1214 Zone151.valid6 Bundle0151.v6
private theorem check1214 : test 1214 Bundle0151.v6 (EdenMoment.prices 1214) pk1214.result = true := by decide +kernel
theorem ok1214 : Done EdenMoment.prices 1214 := ⟨Bundle0151.v6,pk1214,check1214⟩

private noncomputable def pk1215 : Packet EdenMoment.prices 1215 Bundle0151.v7 :=
  witness% EdenMoment.prices 1215 Zone151.valid7 Bundle0151.v7
private theorem check1215 : test 1215 Bundle0151.v7 (EdenMoment.prices 1215) pk1215.result = true := by decide +kernel
theorem ok1215 : Done EdenMoment.prices 1215 := ⟨Bundle0151.v7,pk1215,check1215⟩
theorem ready : Complete prices 1212 1216 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1212) (EdenMoment.single ok1213)) (EdenMoment.merge (EdenMoment.single ok1214) (EdenMoment.single ok1215)))
end TiltSeg0303
#print axioms TiltSeg0303.ready
