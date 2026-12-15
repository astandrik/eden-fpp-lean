import TiltDB
import TiltImport
import Zone0784
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1568

private noncomputable def pk6272 : Packet EdenMoment.prices 6272 Bundle0784.v0 :=
  witness% EdenMoment.prices 6272 Zone784.valid0 Bundle0784.v0
private theorem check6272 : test 6272 Bundle0784.v0 (EdenMoment.prices 6272) pk6272.result = true := by decide +kernel
theorem ok6272 : Done EdenMoment.prices 6272 := ⟨Bundle0784.v0,pk6272,check6272⟩

private noncomputable def pk6273 : Packet EdenMoment.prices 6273 Bundle0784.v1 :=
  witness% EdenMoment.prices 6273 Zone784.valid1 Bundle0784.v1
private theorem check6273 : test 6273 Bundle0784.v1 (EdenMoment.prices 6273) pk6273.result = true := by decide +kernel
theorem ok6273 : Done EdenMoment.prices 6273 := ⟨Bundle0784.v1,pk6273,check6273⟩

private noncomputable def pk6274 : Packet EdenMoment.prices 6274 Bundle0784.v2 :=
  witness% EdenMoment.prices 6274 Zone784.valid2 Bundle0784.v2
private theorem check6274 : test 6274 Bundle0784.v2 (EdenMoment.prices 6274) pk6274.result = true := by decide +kernel
theorem ok6274 : Done EdenMoment.prices 6274 := ⟨Bundle0784.v2,pk6274,check6274⟩

private noncomputable def pk6275 : Packet EdenMoment.prices 6275 Bundle0784.v3 :=
  witness% EdenMoment.prices 6275 Zone784.valid3 Bundle0784.v3
private theorem check6275 : test 6275 Bundle0784.v3 (EdenMoment.prices 6275) pk6275.result = true := by decide +kernel
theorem ok6275 : Done EdenMoment.prices 6275 := ⟨Bundle0784.v3,pk6275,check6275⟩
theorem ready : Complete prices 6272 6276 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6272) (EdenMoment.single ok6273)) (EdenMoment.merge (EdenMoment.single ok6274) (EdenMoment.single ok6275)))
end TiltSeg1568
#print axioms TiltSeg1568.ready
