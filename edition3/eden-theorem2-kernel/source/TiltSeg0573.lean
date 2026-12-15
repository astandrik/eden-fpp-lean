import TiltDB
import TiltImport
import Zone0286
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0573

private noncomputable def pk2292 : Packet EdenMoment.prices 2292 Bundle0286.v4 :=
  witness% EdenMoment.prices 2292 Zone286.valid4 Bundle0286.v4
private theorem check2292 : test 2292 Bundle0286.v4 (EdenMoment.prices 2292) pk2292.result = true := by decide +kernel
theorem ok2292 : Done EdenMoment.prices 2292 := ⟨Bundle0286.v4,pk2292,check2292⟩

private noncomputable def pk2293 : Packet EdenMoment.prices 2293 Bundle0286.v5 :=
  witness% EdenMoment.prices 2293 Zone286.valid5 Bundle0286.v5
private theorem check2293 : test 2293 Bundle0286.v5 (EdenMoment.prices 2293) pk2293.result = true := by decide +kernel
theorem ok2293 : Done EdenMoment.prices 2293 := ⟨Bundle0286.v5,pk2293,check2293⟩

private noncomputable def pk2294 : Packet EdenMoment.prices 2294 Bundle0286.v6 :=
  witness% EdenMoment.prices 2294 Zone286.valid6 Bundle0286.v6
private theorem check2294 : test 2294 Bundle0286.v6 (EdenMoment.prices 2294) pk2294.result = true := by decide +kernel
theorem ok2294 : Done EdenMoment.prices 2294 := ⟨Bundle0286.v6,pk2294,check2294⟩

private noncomputable def pk2295 : Packet EdenMoment.prices 2295 Bundle0286.v7 :=
  witness% EdenMoment.prices 2295 Zone286.valid7 Bundle0286.v7
private theorem check2295 : test 2295 Bundle0286.v7 (EdenMoment.prices 2295) pk2295.result = true := by decide +kernel
theorem ok2295 : Done EdenMoment.prices 2295 := ⟨Bundle0286.v7,pk2295,check2295⟩
theorem ready : Complete prices 2292 2296 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2292) (EdenMoment.single ok2293)) (EdenMoment.merge (EdenMoment.single ok2294) (EdenMoment.single ok2295)))
end TiltSeg0573
#print axioms TiltSeg0573.ready
