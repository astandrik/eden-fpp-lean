import TiltDB
import TiltImport
import Zone0412
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0825

private noncomputable def pk3300 : Packet EdenMoment.prices 3300 Bundle0412.v4 :=
  witness% EdenMoment.prices 3300 Zone412.valid4 Bundle0412.v4
private theorem check3300 : test 3300 Bundle0412.v4 (EdenMoment.prices 3300) pk3300.result = true := by decide +kernel
theorem ok3300 : Done EdenMoment.prices 3300 := ⟨Bundle0412.v4,pk3300,check3300⟩

private noncomputable def pk3301 : Packet EdenMoment.prices 3301 Bundle0412.v5 :=
  witness% EdenMoment.prices 3301 Zone412.valid5 Bundle0412.v5
private theorem check3301 : test 3301 Bundle0412.v5 (EdenMoment.prices 3301) pk3301.result = true := by decide +kernel
theorem ok3301 : Done EdenMoment.prices 3301 := ⟨Bundle0412.v5,pk3301,check3301⟩

private noncomputable def pk3302 : Packet EdenMoment.prices 3302 Bundle0412.v6 :=
  witness% EdenMoment.prices 3302 Zone412.valid6 Bundle0412.v6
private theorem check3302 : test 3302 Bundle0412.v6 (EdenMoment.prices 3302) pk3302.result = true := by decide +kernel
theorem ok3302 : Done EdenMoment.prices 3302 := ⟨Bundle0412.v6,pk3302,check3302⟩

private noncomputable def pk3303 : Packet EdenMoment.prices 3303 Bundle0412.v7 :=
  witness% EdenMoment.prices 3303 Zone412.valid7 Bundle0412.v7
private theorem check3303 : test 3303 Bundle0412.v7 (EdenMoment.prices 3303) pk3303.result = true := by decide +kernel
theorem ok3303 : Done EdenMoment.prices 3303 := ⟨Bundle0412.v7,pk3303,check3303⟩
theorem ready : Complete prices 3300 3304 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3300) (EdenMoment.single ok3301)) (EdenMoment.merge (EdenMoment.single ok3302) (EdenMoment.single ok3303)))
end TiltSeg0825
#print axioms TiltSeg0825.ready
