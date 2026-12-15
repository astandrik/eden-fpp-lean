import TiltDB
import TiltImport
import Zone0417
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0835

private noncomputable def pk3340 : Packet EdenMoment.prices 3340 Bundle0417.v4 :=
  witness% EdenMoment.prices 3340 Zone417.valid4 Bundle0417.v4
private theorem check3340 : test 3340 Bundle0417.v4 (EdenMoment.prices 3340) pk3340.result = true := by decide +kernel
theorem ok3340 : Done EdenMoment.prices 3340 := ⟨Bundle0417.v4,pk3340,check3340⟩

private noncomputable def pk3341 : Packet EdenMoment.prices 3341 Bundle0417.v5 :=
  witness% EdenMoment.prices 3341 Zone417.valid5 Bundle0417.v5
private theorem check3341 : test 3341 Bundle0417.v5 (EdenMoment.prices 3341) pk3341.result = true := by decide +kernel
theorem ok3341 : Done EdenMoment.prices 3341 := ⟨Bundle0417.v5,pk3341,check3341⟩

private noncomputable def pk3342 : Packet EdenMoment.prices 3342 Bundle0417.v6 :=
  witness% EdenMoment.prices 3342 Zone417.valid6 Bundle0417.v6
private theorem check3342 : test 3342 Bundle0417.v6 (EdenMoment.prices 3342) pk3342.result = true := by decide +kernel
theorem ok3342 : Done EdenMoment.prices 3342 := ⟨Bundle0417.v6,pk3342,check3342⟩

private noncomputable def pk3343 : Packet EdenMoment.prices 3343 Bundle0417.v7 :=
  witness% EdenMoment.prices 3343 Zone417.valid7 Bundle0417.v7
private theorem check3343 : test 3343 Bundle0417.v7 (EdenMoment.prices 3343) pk3343.result = true := by decide +kernel
theorem ok3343 : Done EdenMoment.prices 3343 := ⟨Bundle0417.v7,pk3343,check3343⟩
theorem ready : Complete prices 3340 3344 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3340) (EdenMoment.single ok3341)) (EdenMoment.merge (EdenMoment.single ok3342) (EdenMoment.single ok3343)))
end TiltSeg0835
#print axioms TiltSeg0835.ready
