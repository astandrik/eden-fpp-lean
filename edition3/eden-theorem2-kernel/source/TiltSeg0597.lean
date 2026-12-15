import TiltDB
import TiltImport
import Zone0298
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0597

private noncomputable def pk2388 : Packet EdenMoment.prices 2388 Bundle0298.v4 :=
  witness% EdenMoment.prices 2388 Zone298.valid4 Bundle0298.v4
private theorem check2388 : test 2388 Bundle0298.v4 (EdenMoment.prices 2388) pk2388.result = true := by decide +kernel
theorem ok2388 : Done EdenMoment.prices 2388 := ⟨Bundle0298.v4,pk2388,check2388⟩

private noncomputable def pk2389 : Packet EdenMoment.prices 2389 Bundle0298.v5 :=
  witness% EdenMoment.prices 2389 Zone298.valid5 Bundle0298.v5
private theorem check2389 : test 2389 Bundle0298.v5 (EdenMoment.prices 2389) pk2389.result = true := by decide +kernel
theorem ok2389 : Done EdenMoment.prices 2389 := ⟨Bundle0298.v5,pk2389,check2389⟩

private noncomputable def pk2390 : Packet EdenMoment.prices 2390 Bundle0298.v6 :=
  witness% EdenMoment.prices 2390 Zone298.valid6 Bundle0298.v6
private theorem check2390 : test 2390 Bundle0298.v6 (EdenMoment.prices 2390) pk2390.result = true := by decide +kernel
theorem ok2390 : Done EdenMoment.prices 2390 := ⟨Bundle0298.v6,pk2390,check2390⟩

private noncomputable def pk2391 : Packet EdenMoment.prices 2391 Bundle0298.v7 :=
  witness% EdenMoment.prices 2391 Zone298.valid7 Bundle0298.v7
private theorem check2391 : test 2391 Bundle0298.v7 (EdenMoment.prices 2391) pk2391.result = true := by decide +kernel
theorem ok2391 : Done EdenMoment.prices 2391 := ⟨Bundle0298.v7,pk2391,check2391⟩
theorem ready : Complete prices 2388 2392 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2388) (EdenMoment.single ok2389)) (EdenMoment.merge (EdenMoment.single ok2390) (EdenMoment.single ok2391)))
end TiltSeg0597
#print axioms TiltSeg0597.ready
