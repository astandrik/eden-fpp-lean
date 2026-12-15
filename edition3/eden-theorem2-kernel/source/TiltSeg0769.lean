import TiltDB
import TiltImport
import Zone0384
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0769

private noncomputable def pk3076 : Packet EdenMoment.prices 3076 Bundle0384.v4 :=
  witness% EdenMoment.prices 3076 Zone384.valid4 Bundle0384.v4
private theorem check3076 : test 3076 Bundle0384.v4 (EdenMoment.prices 3076) pk3076.result = true := by decide +kernel
theorem ok3076 : Done EdenMoment.prices 3076 := ⟨Bundle0384.v4,pk3076,check3076⟩

private noncomputable def pk3077 : Packet EdenMoment.prices 3077 Bundle0384.v5 :=
  witness% EdenMoment.prices 3077 Zone384.valid5 Bundle0384.v5
private theorem check3077 : test 3077 Bundle0384.v5 (EdenMoment.prices 3077) pk3077.result = true := by decide +kernel
theorem ok3077 : Done EdenMoment.prices 3077 := ⟨Bundle0384.v5,pk3077,check3077⟩

private noncomputable def pk3078 : Packet EdenMoment.prices 3078 Bundle0384.v6 :=
  witness% EdenMoment.prices 3078 Zone384.valid6 Bundle0384.v6
private theorem check3078 : test 3078 Bundle0384.v6 (EdenMoment.prices 3078) pk3078.result = true := by decide +kernel
theorem ok3078 : Done EdenMoment.prices 3078 := ⟨Bundle0384.v6,pk3078,check3078⟩

private noncomputable def pk3079 : Packet EdenMoment.prices 3079 Bundle0384.v7 :=
  witness% EdenMoment.prices 3079 Zone384.valid7 Bundle0384.v7
private theorem check3079 : test 3079 Bundle0384.v7 (EdenMoment.prices 3079) pk3079.result = true := by decide +kernel
theorem ok3079 : Done EdenMoment.prices 3079 := ⟨Bundle0384.v7,pk3079,check3079⟩
theorem ready : Complete prices 3076 3080 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3076) (EdenMoment.single ok3077)) (EdenMoment.merge (EdenMoment.single ok3078) (EdenMoment.single ok3079)))
end TiltSeg0769
#print axioms TiltSeg0769.ready
