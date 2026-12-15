import TiltDB
import TiltImport
import Zone0423
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0847

private noncomputable def pk3388 : Packet EdenMoment.prices 3388 Bundle0423.v4 :=
  witness% EdenMoment.prices 3388 Zone423.valid4 Bundle0423.v4
private theorem check3388 : test 3388 Bundle0423.v4 (EdenMoment.prices 3388) pk3388.result = true := by decide +kernel
theorem ok3388 : Done EdenMoment.prices 3388 := ⟨Bundle0423.v4,pk3388,check3388⟩

private noncomputable def pk3389 : Packet EdenMoment.prices 3389 Bundle0423.v5 :=
  witness% EdenMoment.prices 3389 Zone423.valid5 Bundle0423.v5
private theorem check3389 : test 3389 Bundle0423.v5 (EdenMoment.prices 3389) pk3389.result = true := by decide +kernel
theorem ok3389 : Done EdenMoment.prices 3389 := ⟨Bundle0423.v5,pk3389,check3389⟩

private noncomputable def pk3390 : Packet EdenMoment.prices 3390 Bundle0423.v6 :=
  witness% EdenMoment.prices 3390 Zone423.valid6 Bundle0423.v6
private theorem check3390 : test 3390 Bundle0423.v6 (EdenMoment.prices 3390) pk3390.result = true := by decide +kernel
theorem ok3390 : Done EdenMoment.prices 3390 := ⟨Bundle0423.v6,pk3390,check3390⟩

private noncomputable def pk3391 : Packet EdenMoment.prices 3391 Bundle0423.v7 :=
  witness% EdenMoment.prices 3391 Zone423.valid7 Bundle0423.v7
private theorem check3391 : test 3391 Bundle0423.v7 (EdenMoment.prices 3391) pk3391.result = true := by decide +kernel
theorem ok3391 : Done EdenMoment.prices 3391 := ⟨Bundle0423.v7,pk3391,check3391⟩
theorem ready : Complete prices 3388 3392 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3388) (EdenMoment.single ok3389)) (EdenMoment.merge (EdenMoment.single ok3390) (EdenMoment.single ok3391)))
end TiltSeg0847
#print axioms TiltSeg0847.ready
