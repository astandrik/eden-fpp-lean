import TiltDB
import TiltImport
import Zone0779
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1558

private noncomputable def pk6232 : Packet EdenMoment.prices 6232 Bundle0779.v0 :=
  witness% EdenMoment.prices 6232 Zone779.valid0 Bundle0779.v0
private theorem check6232 : test 6232 Bundle0779.v0 (EdenMoment.prices 6232) pk6232.result = true := by decide +kernel
theorem ok6232 : Done EdenMoment.prices 6232 := ⟨Bundle0779.v0,pk6232,check6232⟩

private noncomputable def pk6233 : Packet EdenMoment.prices 6233 Bundle0779.v1 :=
  witness% EdenMoment.prices 6233 Zone779.valid1 Bundle0779.v1
private theorem check6233 : test 6233 Bundle0779.v1 (EdenMoment.prices 6233) pk6233.result = true := by decide +kernel
theorem ok6233 : Done EdenMoment.prices 6233 := ⟨Bundle0779.v1,pk6233,check6233⟩

private noncomputable def pk6234 : Packet EdenMoment.prices 6234 Bundle0779.v2 :=
  witness% EdenMoment.prices 6234 Zone779.valid2 Bundle0779.v2
private theorem check6234 : test 6234 Bundle0779.v2 (EdenMoment.prices 6234) pk6234.result = true := by decide +kernel
theorem ok6234 : Done EdenMoment.prices 6234 := ⟨Bundle0779.v2,pk6234,check6234⟩

private noncomputable def pk6235 : Packet EdenMoment.prices 6235 Bundle0779.v3 :=
  witness% EdenMoment.prices 6235 Zone779.valid3 Bundle0779.v3
private theorem check6235 : test 6235 Bundle0779.v3 (EdenMoment.prices 6235) pk6235.result = true := by decide +kernel
theorem ok6235 : Done EdenMoment.prices 6235 := ⟨Bundle0779.v3,pk6235,check6235⟩
theorem ready : Complete prices 6232 6236 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6232) (EdenMoment.single ok6233)) (EdenMoment.merge (EdenMoment.single ok6234) (EdenMoment.single ok6235)))
end TiltSeg1558
#print axioms TiltSeg1558.ready
