import TiltDB
import TiltImport
import Zone0283
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0566

private noncomputable def pk2264 : Packet EdenMoment.prices 2264 Bundle0283.v0 :=
  witness% EdenMoment.prices 2264 Zone283.valid0 Bundle0283.v0
private theorem check2264 : test 2264 Bundle0283.v0 (EdenMoment.prices 2264) pk2264.result = true := by decide +kernel
theorem ok2264 : Done EdenMoment.prices 2264 := ⟨Bundle0283.v0,pk2264,check2264⟩

private noncomputable def pk2265 : Packet EdenMoment.prices 2265 Bundle0283.v1 :=
  witness% EdenMoment.prices 2265 Zone283.valid1 Bundle0283.v1
private theorem check2265 : test 2265 Bundle0283.v1 (EdenMoment.prices 2265) pk2265.result = true := by decide +kernel
theorem ok2265 : Done EdenMoment.prices 2265 := ⟨Bundle0283.v1,pk2265,check2265⟩

private noncomputable def pk2266 : Packet EdenMoment.prices 2266 Bundle0283.v2 :=
  witness% EdenMoment.prices 2266 Zone283.valid2 Bundle0283.v2
private theorem check2266 : test 2266 Bundle0283.v2 (EdenMoment.prices 2266) pk2266.result = true := by decide +kernel
theorem ok2266 : Done EdenMoment.prices 2266 := ⟨Bundle0283.v2,pk2266,check2266⟩

private noncomputable def pk2267 : Packet EdenMoment.prices 2267 Bundle0283.v3 :=
  witness% EdenMoment.prices 2267 Zone283.valid3 Bundle0283.v3
private theorem check2267 : test 2267 Bundle0283.v3 (EdenMoment.prices 2267) pk2267.result = true := by decide +kernel
theorem ok2267 : Done EdenMoment.prices 2267 := ⟨Bundle0283.v3,pk2267,check2267⟩
theorem ready : Complete prices 2264 2268 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2264) (EdenMoment.single ok2265)) (EdenMoment.merge (EdenMoment.single ok2266) (EdenMoment.single ok2267)))
end TiltSeg0566
#print axioms TiltSeg0566.ready
