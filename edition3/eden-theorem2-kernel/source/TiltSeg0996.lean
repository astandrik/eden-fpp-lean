import TiltDB
import TiltImport
import Zone0498
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0996

private noncomputable def pk3984 : Packet EdenMoment.prices 3984 Bundle0498.v0 :=
  witness% EdenMoment.prices 3984 Zone498.valid0 Bundle0498.v0
private theorem check3984 : test 3984 Bundle0498.v0 (EdenMoment.prices 3984) pk3984.result = true := by decide +kernel
theorem ok3984 : Done EdenMoment.prices 3984 := ⟨Bundle0498.v0,pk3984,check3984⟩

private noncomputable def pk3985 : Packet EdenMoment.prices 3985 Bundle0498.v1 :=
  witness% EdenMoment.prices 3985 Zone498.valid1 Bundle0498.v1
private theorem check3985 : test 3985 Bundle0498.v1 (EdenMoment.prices 3985) pk3985.result = true := by decide +kernel
theorem ok3985 : Done EdenMoment.prices 3985 := ⟨Bundle0498.v1,pk3985,check3985⟩

private noncomputable def pk3986 : Packet EdenMoment.prices 3986 Bundle0498.v2 :=
  witness% EdenMoment.prices 3986 Zone498.valid2 Bundle0498.v2
private theorem check3986 : test 3986 Bundle0498.v2 (EdenMoment.prices 3986) pk3986.result = true := by decide +kernel
theorem ok3986 : Done EdenMoment.prices 3986 := ⟨Bundle0498.v2,pk3986,check3986⟩

private noncomputable def pk3987 : Packet EdenMoment.prices 3987 Bundle0498.v3 :=
  witness% EdenMoment.prices 3987 Zone498.valid3 Bundle0498.v3
private theorem check3987 : test 3987 Bundle0498.v3 (EdenMoment.prices 3987) pk3987.result = true := by decide +kernel
theorem ok3987 : Done EdenMoment.prices 3987 := ⟨Bundle0498.v3,pk3987,check3987⟩
theorem ready : Complete prices 3984 3988 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3984) (EdenMoment.single ok3985)) (EdenMoment.merge (EdenMoment.single ok3986) (EdenMoment.single ok3987)))
end TiltSeg0996
#print axioms TiltSeg0996.ready
