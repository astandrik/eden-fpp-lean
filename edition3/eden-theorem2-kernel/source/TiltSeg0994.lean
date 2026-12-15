import TiltDB
import TiltImport
import Zone0497
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0994

private noncomputable def pk3976 : Packet EdenMoment.prices 3976 Bundle0497.v0 :=
  witness% EdenMoment.prices 3976 Zone497.valid0 Bundle0497.v0
private theorem check3976 : test 3976 Bundle0497.v0 (EdenMoment.prices 3976) pk3976.result = true := by decide +kernel
theorem ok3976 : Done EdenMoment.prices 3976 := ⟨Bundle0497.v0,pk3976,check3976⟩

private noncomputable def pk3977 : Packet EdenMoment.prices 3977 Bundle0497.v1 :=
  witness% EdenMoment.prices 3977 Zone497.valid1 Bundle0497.v1
private theorem check3977 : test 3977 Bundle0497.v1 (EdenMoment.prices 3977) pk3977.result = true := by decide +kernel
theorem ok3977 : Done EdenMoment.prices 3977 := ⟨Bundle0497.v1,pk3977,check3977⟩

private noncomputable def pk3978 : Packet EdenMoment.prices 3978 Bundle0497.v2 :=
  witness% EdenMoment.prices 3978 Zone497.valid2 Bundle0497.v2
private theorem check3978 : test 3978 Bundle0497.v2 (EdenMoment.prices 3978) pk3978.result = true := by decide +kernel
theorem ok3978 : Done EdenMoment.prices 3978 := ⟨Bundle0497.v2,pk3978,check3978⟩

private noncomputable def pk3979 : Packet EdenMoment.prices 3979 Bundle0497.v3 :=
  witness% EdenMoment.prices 3979 Zone497.valid3 Bundle0497.v3
private theorem check3979 : test 3979 Bundle0497.v3 (EdenMoment.prices 3979) pk3979.result = true := by decide +kernel
theorem ok3979 : Done EdenMoment.prices 3979 := ⟨Bundle0497.v3,pk3979,check3979⟩
theorem ready : Complete prices 3976 3980 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3976) (EdenMoment.single ok3977)) (EdenMoment.merge (EdenMoment.single ok3978) (EdenMoment.single ok3979)))
end TiltSeg0994
#print axioms TiltSeg0994.ready
