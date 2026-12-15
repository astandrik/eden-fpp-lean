import TiltDB
import TiltImport
import Zone0505
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1011

private noncomputable def pk4044 : Packet EdenMoment.prices 4044 Bundle0505.v4 :=
  witness% EdenMoment.prices 4044 Zone505.valid4 Bundle0505.v4
private theorem check4044 : test 4044 Bundle0505.v4 (EdenMoment.prices 4044) pk4044.result = true := by decide +kernel
theorem ok4044 : Done EdenMoment.prices 4044 := ⟨Bundle0505.v4,pk4044,check4044⟩

private noncomputable def pk4045 : Packet EdenMoment.prices 4045 Bundle0505.v5 :=
  witness% EdenMoment.prices 4045 Zone505.valid5 Bundle0505.v5
private theorem check4045 : test 4045 Bundle0505.v5 (EdenMoment.prices 4045) pk4045.result = true := by decide +kernel
theorem ok4045 : Done EdenMoment.prices 4045 := ⟨Bundle0505.v5,pk4045,check4045⟩

private noncomputable def pk4046 : Packet EdenMoment.prices 4046 Bundle0505.v6 :=
  witness% EdenMoment.prices 4046 Zone505.valid6 Bundle0505.v6
private theorem check4046 : test 4046 Bundle0505.v6 (EdenMoment.prices 4046) pk4046.result = true := by decide +kernel
theorem ok4046 : Done EdenMoment.prices 4046 := ⟨Bundle0505.v6,pk4046,check4046⟩

private noncomputable def pk4047 : Packet EdenMoment.prices 4047 Bundle0505.v7 :=
  witness% EdenMoment.prices 4047 Zone505.valid7 Bundle0505.v7
private theorem check4047 : test 4047 Bundle0505.v7 (EdenMoment.prices 4047) pk4047.result = true := by decide +kernel
theorem ok4047 : Done EdenMoment.prices 4047 := ⟨Bundle0505.v7,pk4047,check4047⟩
theorem ready : Complete prices 4044 4048 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4044) (EdenMoment.single ok4045)) (EdenMoment.merge (EdenMoment.single ok4046) (EdenMoment.single ok4047)))
end TiltSeg1011
#print axioms TiltSeg1011.ready
