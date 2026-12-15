import TiltDB
import TiltImport
import Zone0479
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0959

private noncomputable def pk3836 : Packet EdenMoment.prices 3836 Bundle0479.v4 :=
  witness% EdenMoment.prices 3836 Zone479.valid4 Bundle0479.v4
private theorem check3836 : test 3836 Bundle0479.v4 (EdenMoment.prices 3836) pk3836.result = true := by decide +kernel
theorem ok3836 : Done EdenMoment.prices 3836 := ⟨Bundle0479.v4,pk3836,check3836⟩

private noncomputable def pk3837 : Packet EdenMoment.prices 3837 Bundle0479.v5 :=
  witness% EdenMoment.prices 3837 Zone479.valid5 Bundle0479.v5
private theorem check3837 : test 3837 Bundle0479.v5 (EdenMoment.prices 3837) pk3837.result = true := by decide +kernel
theorem ok3837 : Done EdenMoment.prices 3837 := ⟨Bundle0479.v5,pk3837,check3837⟩

private noncomputable def pk3838 : Packet EdenMoment.prices 3838 Bundle0479.v6 :=
  witness% EdenMoment.prices 3838 Zone479.valid6 Bundle0479.v6
private theorem check3838 : test 3838 Bundle0479.v6 (EdenMoment.prices 3838) pk3838.result = true := by decide +kernel
theorem ok3838 : Done EdenMoment.prices 3838 := ⟨Bundle0479.v6,pk3838,check3838⟩

private noncomputable def pk3839 : Packet EdenMoment.prices 3839 Bundle0479.v7 :=
  witness% EdenMoment.prices 3839 Zone479.valid7 Bundle0479.v7
private theorem check3839 : test 3839 Bundle0479.v7 (EdenMoment.prices 3839) pk3839.result = true := by decide +kernel
theorem ok3839 : Done EdenMoment.prices 3839 := ⟨Bundle0479.v7,pk3839,check3839⟩
theorem ready : Complete prices 3836 3840 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3836) (EdenMoment.single ok3837)) (EdenMoment.merge (EdenMoment.single ok3838) (EdenMoment.single ok3839)))
end TiltSeg0959
#print axioms TiltSeg0959.ready
