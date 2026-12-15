import TiltDB
import TiltImport
import Zone0115
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0231

private noncomputable def pk924 : Packet EdenMoment.prices 924 Bundle0115.v4 :=
  witness% EdenMoment.prices 924 Zone115.valid4 Bundle0115.v4
private theorem check924 : test 924 Bundle0115.v4 (EdenMoment.prices 924) pk924.result = true := by decide +kernel
theorem ok924 : Done EdenMoment.prices 924 := ⟨Bundle0115.v4,pk924,check924⟩

private noncomputable def pk925 : Packet EdenMoment.prices 925 Bundle0115.v5 :=
  witness% EdenMoment.prices 925 Zone115.valid5 Bundle0115.v5
private theorem check925 : test 925 Bundle0115.v5 (EdenMoment.prices 925) pk925.result = true := by decide +kernel
theorem ok925 : Done EdenMoment.prices 925 := ⟨Bundle0115.v5,pk925,check925⟩

private noncomputable def pk926 : Packet EdenMoment.prices 926 Bundle0115.v6 :=
  witness% EdenMoment.prices 926 Zone115.valid6 Bundle0115.v6
private theorem check926 : test 926 Bundle0115.v6 (EdenMoment.prices 926) pk926.result = true := by decide +kernel
theorem ok926 : Done EdenMoment.prices 926 := ⟨Bundle0115.v6,pk926,check926⟩

private noncomputable def pk927 : Packet EdenMoment.prices 927 Bundle0115.v7 :=
  witness% EdenMoment.prices 927 Zone115.valid7 Bundle0115.v7
private theorem check927 : test 927 Bundle0115.v7 (EdenMoment.prices 927) pk927.result = true := by decide +kernel
theorem ok927 : Done EdenMoment.prices 927 := ⟨Bundle0115.v7,pk927,check927⟩
theorem ready : Complete prices 924 928 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok924) (EdenMoment.single ok925)) (EdenMoment.merge (EdenMoment.single ok926) (EdenMoment.single ok927)))
end TiltSeg0231
#print axioms TiltSeg0231.ready
