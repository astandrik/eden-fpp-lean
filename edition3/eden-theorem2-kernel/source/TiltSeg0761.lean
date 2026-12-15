import TiltDB
import TiltImport
import Zone0380
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0761

private noncomputable def pk3044 : Packet EdenMoment.prices 3044 Bundle0380.v4 :=
  witness% EdenMoment.prices 3044 Zone380.valid4 Bundle0380.v4
private theorem check3044 : test 3044 Bundle0380.v4 (EdenMoment.prices 3044) pk3044.result = true := by decide +kernel
theorem ok3044 : Done EdenMoment.prices 3044 := ⟨Bundle0380.v4,pk3044,check3044⟩

private noncomputable def pk3045 : Packet EdenMoment.prices 3045 Bundle0380.v5 :=
  witness% EdenMoment.prices 3045 Zone380.valid5 Bundle0380.v5
private theorem check3045 : test 3045 Bundle0380.v5 (EdenMoment.prices 3045) pk3045.result = true := by decide +kernel
theorem ok3045 : Done EdenMoment.prices 3045 := ⟨Bundle0380.v5,pk3045,check3045⟩

private noncomputable def pk3046 : Packet EdenMoment.prices 3046 Bundle0380.v6 :=
  witness% EdenMoment.prices 3046 Zone380.valid6 Bundle0380.v6
private theorem check3046 : test 3046 Bundle0380.v6 (EdenMoment.prices 3046) pk3046.result = true := by decide +kernel
theorem ok3046 : Done EdenMoment.prices 3046 := ⟨Bundle0380.v6,pk3046,check3046⟩

private noncomputable def pk3047 : Packet EdenMoment.prices 3047 Bundle0380.v7 :=
  witness% EdenMoment.prices 3047 Zone380.valid7 Bundle0380.v7
private theorem check3047 : test 3047 Bundle0380.v7 (EdenMoment.prices 3047) pk3047.result = true := by decide +kernel
theorem ok3047 : Done EdenMoment.prices 3047 := ⟨Bundle0380.v7,pk3047,check3047⟩
theorem ready : Complete prices 3044 3048 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3044) (EdenMoment.single ok3045)) (EdenMoment.merge (EdenMoment.single ok3046) (EdenMoment.single ok3047)))
end TiltSeg0761
#print axioms TiltSeg0761.ready
