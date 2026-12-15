import TiltDB
import TiltImport
import Zone0783
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1566

private noncomputable def pk6264 : Packet EdenMoment.prices 6264 Bundle0783.v0 :=
  witness% EdenMoment.prices 6264 Zone783.valid0 Bundle0783.v0
private theorem check6264 : test 6264 Bundle0783.v0 (EdenMoment.prices 6264) pk6264.result = true := by decide +kernel
theorem ok6264 : Done EdenMoment.prices 6264 := ⟨Bundle0783.v0,pk6264,check6264⟩

private noncomputable def pk6265 : Packet EdenMoment.prices 6265 Bundle0783.v1 :=
  witness% EdenMoment.prices 6265 Zone783.valid1 Bundle0783.v1
private theorem check6265 : test 6265 Bundle0783.v1 (EdenMoment.prices 6265) pk6265.result = true := by decide +kernel
theorem ok6265 : Done EdenMoment.prices 6265 := ⟨Bundle0783.v1,pk6265,check6265⟩

private noncomputable def pk6266 : Packet EdenMoment.prices 6266 Bundle0783.v2 :=
  witness% EdenMoment.prices 6266 Zone783.valid2 Bundle0783.v2
private theorem check6266 : test 6266 Bundle0783.v2 (EdenMoment.prices 6266) pk6266.result = true := by decide +kernel
theorem ok6266 : Done EdenMoment.prices 6266 := ⟨Bundle0783.v2,pk6266,check6266⟩

private noncomputable def pk6267 : Packet EdenMoment.prices 6267 Bundle0783.v3 :=
  witness% EdenMoment.prices 6267 Zone783.valid3 Bundle0783.v3
private theorem check6267 : test 6267 Bundle0783.v3 (EdenMoment.prices 6267) pk6267.result = true := by decide +kernel
theorem ok6267 : Done EdenMoment.prices 6267 := ⟨Bundle0783.v3,pk6267,check6267⟩
theorem ready : Complete prices 6264 6268 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6264) (EdenMoment.single ok6265)) (EdenMoment.merge (EdenMoment.single ok6266) (EdenMoment.single ok6267)))
end TiltSeg1566
#print axioms TiltSeg1566.ready
