import TiltDB
import TiltImport
import Zone0288
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0576

private noncomputable def pk2304 : Packet EdenMoment.prices 2304 Bundle0288.v0 :=
  witness% EdenMoment.prices 2304 Zone288.valid0 Bundle0288.v0
private theorem check2304 : test 2304 Bundle0288.v0 (EdenMoment.prices 2304) pk2304.result = true := by decide +kernel
theorem ok2304 : Done EdenMoment.prices 2304 := ⟨Bundle0288.v0,pk2304,check2304⟩

private noncomputable def pk2305 : Packet EdenMoment.prices 2305 Bundle0288.v1 :=
  witness% EdenMoment.prices 2305 Zone288.valid1 Bundle0288.v1
private theorem check2305 : test 2305 Bundle0288.v1 (EdenMoment.prices 2305) pk2305.result = true := by decide +kernel
theorem ok2305 : Done EdenMoment.prices 2305 := ⟨Bundle0288.v1,pk2305,check2305⟩

private noncomputable def pk2306 : Packet EdenMoment.prices 2306 Bundle0288.v2 :=
  witness% EdenMoment.prices 2306 Zone288.valid2 Bundle0288.v2
private theorem check2306 : test 2306 Bundle0288.v2 (EdenMoment.prices 2306) pk2306.result = true := by decide +kernel
theorem ok2306 : Done EdenMoment.prices 2306 := ⟨Bundle0288.v2,pk2306,check2306⟩

private noncomputable def pk2307 : Packet EdenMoment.prices 2307 Bundle0288.v3 :=
  witness% EdenMoment.prices 2307 Zone288.valid3 Bundle0288.v3
private theorem check2307 : test 2307 Bundle0288.v3 (EdenMoment.prices 2307) pk2307.result = true := by decide +kernel
theorem ok2307 : Done EdenMoment.prices 2307 := ⟨Bundle0288.v3,pk2307,check2307⟩
theorem ready : Complete prices 2304 2308 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2304) (EdenMoment.single ok2305)) (EdenMoment.merge (EdenMoment.single ok2306) (EdenMoment.single ok2307)))
end TiltSeg0576
#print axioms TiltSeg0576.ready
