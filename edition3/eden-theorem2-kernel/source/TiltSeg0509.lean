import TiltDB
import TiltImport
import Zone0254
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0509

private noncomputable def pk2036 : Packet EdenMoment.prices 2036 Bundle0254.v4 :=
  witness% EdenMoment.prices 2036 Zone254.valid4 Bundle0254.v4
private theorem check2036 : test 2036 Bundle0254.v4 (EdenMoment.prices 2036) pk2036.result = true := by decide +kernel
theorem ok2036 : Done EdenMoment.prices 2036 := ⟨Bundle0254.v4,pk2036,check2036⟩

private noncomputable def pk2037 : Packet EdenMoment.prices 2037 Bundle0254.v5 :=
  witness% EdenMoment.prices 2037 Zone254.valid5 Bundle0254.v5
private theorem check2037 : test 2037 Bundle0254.v5 (EdenMoment.prices 2037) pk2037.result = true := by decide +kernel
theorem ok2037 : Done EdenMoment.prices 2037 := ⟨Bundle0254.v5,pk2037,check2037⟩

private noncomputable def pk2038 : Packet EdenMoment.prices 2038 Bundle0254.v6 :=
  witness% EdenMoment.prices 2038 Zone254.valid6 Bundle0254.v6
private theorem check2038 : test 2038 Bundle0254.v6 (EdenMoment.prices 2038) pk2038.result = true := by decide +kernel
theorem ok2038 : Done EdenMoment.prices 2038 := ⟨Bundle0254.v6,pk2038,check2038⟩

private noncomputable def pk2039 : Packet EdenMoment.prices 2039 Bundle0254.v7 :=
  witness% EdenMoment.prices 2039 Zone254.valid7 Bundle0254.v7
private theorem check2039 : test 2039 Bundle0254.v7 (EdenMoment.prices 2039) pk2039.result = true := by decide +kernel
theorem ok2039 : Done EdenMoment.prices 2039 := ⟨Bundle0254.v7,pk2039,check2039⟩
theorem ready : Complete prices 2036 2040 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2036) (EdenMoment.single ok2037)) (EdenMoment.merge (EdenMoment.single ok2038) (EdenMoment.single ok2039)))
end TiltSeg0509
#print axioms TiltSeg0509.ready
