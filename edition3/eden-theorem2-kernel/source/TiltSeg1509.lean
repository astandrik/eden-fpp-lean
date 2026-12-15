import TiltDB
import TiltImport
import Zone0754
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1509

private noncomputable def pk6036 : Packet EdenMoment.prices 6036 Bundle0754.v4 :=
  witness% EdenMoment.prices 6036 Zone754.valid4 Bundle0754.v4
private theorem check6036 : test 6036 Bundle0754.v4 (EdenMoment.prices 6036) pk6036.result = true := by decide +kernel
theorem ok6036 : Done EdenMoment.prices 6036 := ⟨Bundle0754.v4,pk6036,check6036⟩

private noncomputable def pk6037 : Packet EdenMoment.prices 6037 Bundle0754.v5 :=
  witness% EdenMoment.prices 6037 Zone754.valid5 Bundle0754.v5
private theorem check6037 : test 6037 Bundle0754.v5 (EdenMoment.prices 6037) pk6037.result = true := by decide +kernel
theorem ok6037 : Done EdenMoment.prices 6037 := ⟨Bundle0754.v5,pk6037,check6037⟩

private noncomputable def pk6038 : Packet EdenMoment.prices 6038 Bundle0754.v6 :=
  witness% EdenMoment.prices 6038 Zone754.valid6 Bundle0754.v6
private theorem check6038 : test 6038 Bundle0754.v6 (EdenMoment.prices 6038) pk6038.result = true := by decide +kernel
theorem ok6038 : Done EdenMoment.prices 6038 := ⟨Bundle0754.v6,pk6038,check6038⟩

private noncomputable def pk6039 : Packet EdenMoment.prices 6039 Bundle0754.v7 :=
  witness% EdenMoment.prices 6039 Zone754.valid7 Bundle0754.v7
private theorem check6039 : test 6039 Bundle0754.v7 (EdenMoment.prices 6039) pk6039.result = true := by decide +kernel
theorem ok6039 : Done EdenMoment.prices 6039 := ⟨Bundle0754.v7,pk6039,check6039⟩
theorem ready : Complete prices 6036 6040 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6036) (EdenMoment.single ok6037)) (EdenMoment.merge (EdenMoment.single ok6038) (EdenMoment.single ok6039)))
end TiltSeg1509
#print axioms TiltSeg1509.ready
