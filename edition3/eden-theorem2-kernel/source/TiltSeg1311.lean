import TiltDB
import TiltImport
import Zone0655
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1311

private noncomputable def pk5244 : Packet EdenMoment.prices 5244 Bundle0655.v4 :=
  witness% EdenMoment.prices 5244 Zone655.valid4 Bundle0655.v4
private theorem check5244 : test 5244 Bundle0655.v4 (EdenMoment.prices 5244) pk5244.result = true := by decide +kernel
theorem ok5244 : Done EdenMoment.prices 5244 := ⟨Bundle0655.v4,pk5244,check5244⟩

private noncomputable def pk5245 : Packet EdenMoment.prices 5245 Bundle0655.v5 :=
  witness% EdenMoment.prices 5245 Zone655.valid5 Bundle0655.v5
private theorem check5245 : test 5245 Bundle0655.v5 (EdenMoment.prices 5245) pk5245.result = true := by decide +kernel
theorem ok5245 : Done EdenMoment.prices 5245 := ⟨Bundle0655.v5,pk5245,check5245⟩

private noncomputable def pk5246 : Packet EdenMoment.prices 5246 Bundle0655.v6 :=
  witness% EdenMoment.prices 5246 Zone655.valid6 Bundle0655.v6
private theorem check5246 : test 5246 Bundle0655.v6 (EdenMoment.prices 5246) pk5246.result = true := by decide +kernel
theorem ok5246 : Done EdenMoment.prices 5246 := ⟨Bundle0655.v6,pk5246,check5246⟩

private noncomputable def pk5247 : Packet EdenMoment.prices 5247 Bundle0655.v7 :=
  witness% EdenMoment.prices 5247 Zone655.valid7 Bundle0655.v7
private theorem check5247 : test 5247 Bundle0655.v7 (EdenMoment.prices 5247) pk5247.result = true := by decide +kernel
theorem ok5247 : Done EdenMoment.prices 5247 := ⟨Bundle0655.v7,pk5247,check5247⟩
theorem ready : Complete prices 5244 5248 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5244) (EdenMoment.single ok5245)) (EdenMoment.merge (EdenMoment.single ok5246) (EdenMoment.single ok5247)))
end TiltSeg1311
#print axioms TiltSeg1311.ready
