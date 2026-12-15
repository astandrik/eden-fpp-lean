import TiltDB
import TiltImport
import Zone0400
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0800

private noncomputable def pk3200 : Packet EdenMoment.prices 3200 Bundle0400.v0 :=
  witness% EdenMoment.prices 3200 Zone400.valid0 Bundle0400.v0
private theorem check3200 : test 3200 Bundle0400.v0 (EdenMoment.prices 3200) pk3200.result = true := by decide +kernel
theorem ok3200 : Done EdenMoment.prices 3200 := ⟨Bundle0400.v0,pk3200,check3200⟩

private noncomputable def pk3201 : Packet EdenMoment.prices 3201 Bundle0400.v1 :=
  witness% EdenMoment.prices 3201 Zone400.valid1 Bundle0400.v1
private theorem check3201 : test 3201 Bundle0400.v1 (EdenMoment.prices 3201) pk3201.result = true := by decide +kernel
theorem ok3201 : Done EdenMoment.prices 3201 := ⟨Bundle0400.v1,pk3201,check3201⟩

private noncomputable def pk3202 : Packet EdenMoment.prices 3202 Bundle0400.v2 :=
  witness% EdenMoment.prices 3202 Zone400.valid2 Bundle0400.v2
private theorem check3202 : test 3202 Bundle0400.v2 (EdenMoment.prices 3202) pk3202.result = true := by decide +kernel
theorem ok3202 : Done EdenMoment.prices 3202 := ⟨Bundle0400.v2,pk3202,check3202⟩

private noncomputable def pk3203 : Packet EdenMoment.prices 3203 Bundle0400.v3 :=
  witness% EdenMoment.prices 3203 Zone400.valid3 Bundle0400.v3
private theorem check3203 : test 3203 Bundle0400.v3 (EdenMoment.prices 3203) pk3203.result = true := by decide +kernel
theorem ok3203 : Done EdenMoment.prices 3203 := ⟨Bundle0400.v3,pk3203,check3203⟩
theorem ready : Complete prices 3200 3204 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3200) (EdenMoment.single ok3201)) (EdenMoment.merge (EdenMoment.single ok3202) (EdenMoment.single ok3203)))
end TiltSeg0800
#print axioms TiltSeg0800.ready
