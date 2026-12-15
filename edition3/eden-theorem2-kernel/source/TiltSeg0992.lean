import TiltDB
import TiltImport
import Zone0496
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0992

private noncomputable def pk3968 : Packet EdenMoment.prices 3968 Bundle0496.v0 :=
  witness% EdenMoment.prices 3968 Zone496.valid0 Bundle0496.v0
private theorem check3968 : test 3968 Bundle0496.v0 (EdenMoment.prices 3968) pk3968.result = true := by decide +kernel
theorem ok3968 : Done EdenMoment.prices 3968 := ⟨Bundle0496.v0,pk3968,check3968⟩

private noncomputable def pk3969 : Packet EdenMoment.prices 3969 Bundle0496.v1 :=
  witness% EdenMoment.prices 3969 Zone496.valid1 Bundle0496.v1
private theorem check3969 : test 3969 Bundle0496.v1 (EdenMoment.prices 3969) pk3969.result = true := by decide +kernel
theorem ok3969 : Done EdenMoment.prices 3969 := ⟨Bundle0496.v1,pk3969,check3969⟩

private noncomputable def pk3970 : Packet EdenMoment.prices 3970 Bundle0496.v2 :=
  witness% EdenMoment.prices 3970 Zone496.valid2 Bundle0496.v2
private theorem check3970 : test 3970 Bundle0496.v2 (EdenMoment.prices 3970) pk3970.result = true := by decide +kernel
theorem ok3970 : Done EdenMoment.prices 3970 := ⟨Bundle0496.v2,pk3970,check3970⟩

private noncomputable def pk3971 : Packet EdenMoment.prices 3971 Bundle0496.v3 :=
  witness% EdenMoment.prices 3971 Zone496.valid3 Bundle0496.v3
private theorem check3971 : test 3971 Bundle0496.v3 (EdenMoment.prices 3971) pk3971.result = true := by decide +kernel
theorem ok3971 : Done EdenMoment.prices 3971 := ⟨Bundle0496.v3,pk3971,check3971⟩
theorem ready : Complete prices 3968 3972 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3968) (EdenMoment.single ok3969)) (EdenMoment.merge (EdenMoment.single ok3970) (EdenMoment.single ok3971)))
end TiltSeg0992
#print axioms TiltSeg0992.ready
