import TiltDB
import TiltImport
import Zone0396
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0793

private noncomputable def pk3172 : Packet EdenMoment.prices 3172 Bundle0396.v4 :=
  witness% EdenMoment.prices 3172 Zone396.valid4 Bundle0396.v4
private theorem check3172 : test 3172 Bundle0396.v4 (EdenMoment.prices 3172) pk3172.result = true := by decide +kernel
theorem ok3172 : Done EdenMoment.prices 3172 := ⟨Bundle0396.v4,pk3172,check3172⟩

private noncomputable def pk3173 : Packet EdenMoment.prices 3173 Bundle0396.v5 :=
  witness% EdenMoment.prices 3173 Zone396.valid5 Bundle0396.v5
private theorem check3173 : test 3173 Bundle0396.v5 (EdenMoment.prices 3173) pk3173.result = true := by decide +kernel
theorem ok3173 : Done EdenMoment.prices 3173 := ⟨Bundle0396.v5,pk3173,check3173⟩

private noncomputable def pk3174 : Packet EdenMoment.prices 3174 Bundle0396.v6 :=
  witness% EdenMoment.prices 3174 Zone396.valid6 Bundle0396.v6
private theorem check3174 : test 3174 Bundle0396.v6 (EdenMoment.prices 3174) pk3174.result = true := by decide +kernel
theorem ok3174 : Done EdenMoment.prices 3174 := ⟨Bundle0396.v6,pk3174,check3174⟩

private noncomputable def pk3175 : Packet EdenMoment.prices 3175 Bundle0396.v7 :=
  witness% EdenMoment.prices 3175 Zone396.valid7 Bundle0396.v7
private theorem check3175 : test 3175 Bundle0396.v7 (EdenMoment.prices 3175) pk3175.result = true := by decide +kernel
theorem ok3175 : Done EdenMoment.prices 3175 := ⟨Bundle0396.v7,pk3175,check3175⟩
theorem ready : Complete prices 3172 3176 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3172) (EdenMoment.single ok3173)) (EdenMoment.merge (EdenMoment.single ok3174) (EdenMoment.single ok3175)))
end TiltSeg0793
#print axioms TiltSeg0793.ready
