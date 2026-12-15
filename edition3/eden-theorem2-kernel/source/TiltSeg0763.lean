import TiltDB
import TiltImport
import Zone0381
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0763

private noncomputable def pk3052 : Packet EdenMoment.prices 3052 Bundle0381.v4 :=
  witness% EdenMoment.prices 3052 Zone381.valid4 Bundle0381.v4
private theorem check3052 : test 3052 Bundle0381.v4 (EdenMoment.prices 3052) pk3052.result = true := by decide +kernel
theorem ok3052 : Done EdenMoment.prices 3052 := ⟨Bundle0381.v4,pk3052,check3052⟩

private noncomputable def pk3053 : Packet EdenMoment.prices 3053 Bundle0381.v5 :=
  witness% EdenMoment.prices 3053 Zone381.valid5 Bundle0381.v5
private theorem check3053 : test 3053 Bundle0381.v5 (EdenMoment.prices 3053) pk3053.result = true := by decide +kernel
theorem ok3053 : Done EdenMoment.prices 3053 := ⟨Bundle0381.v5,pk3053,check3053⟩

private noncomputable def pk3054 : Packet EdenMoment.prices 3054 Bundle0381.v6 :=
  witness% EdenMoment.prices 3054 Zone381.valid6 Bundle0381.v6
private theorem check3054 : test 3054 Bundle0381.v6 (EdenMoment.prices 3054) pk3054.result = true := by decide +kernel
theorem ok3054 : Done EdenMoment.prices 3054 := ⟨Bundle0381.v6,pk3054,check3054⟩

private noncomputable def pk3055 : Packet EdenMoment.prices 3055 Bundle0381.v7 :=
  witness% EdenMoment.prices 3055 Zone381.valid7 Bundle0381.v7
private theorem check3055 : test 3055 Bundle0381.v7 (EdenMoment.prices 3055) pk3055.result = true := by decide +kernel
theorem ok3055 : Done EdenMoment.prices 3055 := ⟨Bundle0381.v7,pk3055,check3055⟩
theorem ready : Complete prices 3052 3056 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3052) (EdenMoment.single ok3053)) (EdenMoment.merge (EdenMoment.single ok3054) (EdenMoment.single ok3055)))
end TiltSeg0763
#print axioms TiltSeg0763.ready
