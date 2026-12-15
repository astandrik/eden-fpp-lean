import TiltDB
import TiltImport
import Zone0289
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0578

private noncomputable def pk2312 : Packet EdenMoment.prices 2312 Bundle0289.v0 :=
  witness% EdenMoment.prices 2312 Zone289.valid0 Bundle0289.v0
private theorem check2312 : test 2312 Bundle0289.v0 (EdenMoment.prices 2312) pk2312.result = true := by decide +kernel
theorem ok2312 : Done EdenMoment.prices 2312 := ⟨Bundle0289.v0,pk2312,check2312⟩

private noncomputable def pk2313 : Packet EdenMoment.prices 2313 Bundle0289.v1 :=
  witness% EdenMoment.prices 2313 Zone289.valid1 Bundle0289.v1
private theorem check2313 : test 2313 Bundle0289.v1 (EdenMoment.prices 2313) pk2313.result = true := by decide +kernel
theorem ok2313 : Done EdenMoment.prices 2313 := ⟨Bundle0289.v1,pk2313,check2313⟩

private noncomputable def pk2314 : Packet EdenMoment.prices 2314 Bundle0289.v2 :=
  witness% EdenMoment.prices 2314 Zone289.valid2 Bundle0289.v2
private theorem check2314 : test 2314 Bundle0289.v2 (EdenMoment.prices 2314) pk2314.result = true := by decide +kernel
theorem ok2314 : Done EdenMoment.prices 2314 := ⟨Bundle0289.v2,pk2314,check2314⟩

private noncomputable def pk2315 : Packet EdenMoment.prices 2315 Bundle0289.v3 :=
  witness% EdenMoment.prices 2315 Zone289.valid3 Bundle0289.v3
private theorem check2315 : test 2315 Bundle0289.v3 (EdenMoment.prices 2315) pk2315.result = true := by decide +kernel
theorem ok2315 : Done EdenMoment.prices 2315 := ⟨Bundle0289.v3,pk2315,check2315⟩
theorem ready : Complete prices 2312 2316 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2312) (EdenMoment.single ok2313)) (EdenMoment.merge (EdenMoment.single ok2314) (EdenMoment.single ok2315)))
end TiltSeg0578
#print axioms TiltSeg0578.ready
