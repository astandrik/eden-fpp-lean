import TiltDB
import TiltImport
import Zone0506
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1012

private noncomputable def pk4048 : Packet EdenMoment.prices 4048 Bundle0506.v0 :=
  witness% EdenMoment.prices 4048 Zone506.valid0 Bundle0506.v0
private theorem check4048 : test 4048 Bundle0506.v0 (EdenMoment.prices 4048) pk4048.result = true := by decide +kernel
theorem ok4048 : Done EdenMoment.prices 4048 := ⟨Bundle0506.v0,pk4048,check4048⟩

private noncomputable def pk4049 : Packet EdenMoment.prices 4049 Bundle0506.v1 :=
  witness% EdenMoment.prices 4049 Zone506.valid1 Bundle0506.v1
private theorem check4049 : test 4049 Bundle0506.v1 (EdenMoment.prices 4049) pk4049.result = true := by decide +kernel
theorem ok4049 : Done EdenMoment.prices 4049 := ⟨Bundle0506.v1,pk4049,check4049⟩

private noncomputable def pk4050 : Packet EdenMoment.prices 4050 Bundle0506.v2 :=
  witness% EdenMoment.prices 4050 Zone506.valid2 Bundle0506.v2
private theorem check4050 : test 4050 Bundle0506.v2 (EdenMoment.prices 4050) pk4050.result = true := by decide +kernel
theorem ok4050 : Done EdenMoment.prices 4050 := ⟨Bundle0506.v2,pk4050,check4050⟩

private noncomputable def pk4051 : Packet EdenMoment.prices 4051 Bundle0506.v3 :=
  witness% EdenMoment.prices 4051 Zone506.valid3 Bundle0506.v3
private theorem check4051 : test 4051 Bundle0506.v3 (EdenMoment.prices 4051) pk4051.result = true := by decide +kernel
theorem ok4051 : Done EdenMoment.prices 4051 := ⟨Bundle0506.v3,pk4051,check4051⟩
theorem ready : Complete prices 4048 4052 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4048) (EdenMoment.single ok4049)) (EdenMoment.merge (EdenMoment.single ok4050) (EdenMoment.single ok4051)))
end TiltSeg1012
#print axioms TiltSeg1012.ready
