import TiltDB
import TiltImport
import Zone0458
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0916

private noncomputable def pk3664 : Packet EdenMoment.prices 3664 Bundle0458.v0 :=
  witness% EdenMoment.prices 3664 Zone458.valid0 Bundle0458.v0
private theorem check3664 : test 3664 Bundle0458.v0 (EdenMoment.prices 3664) pk3664.result = true := by decide +kernel
theorem ok3664 : Done EdenMoment.prices 3664 := ⟨Bundle0458.v0,pk3664,check3664⟩

private noncomputable def pk3665 : Packet EdenMoment.prices 3665 Bundle0458.v1 :=
  witness% EdenMoment.prices 3665 Zone458.valid1 Bundle0458.v1
private theorem check3665 : test 3665 Bundle0458.v1 (EdenMoment.prices 3665) pk3665.result = true := by decide +kernel
theorem ok3665 : Done EdenMoment.prices 3665 := ⟨Bundle0458.v1,pk3665,check3665⟩

private noncomputable def pk3666 : Packet EdenMoment.prices 3666 Bundle0458.v2 :=
  witness% EdenMoment.prices 3666 Zone458.valid2 Bundle0458.v2
private theorem check3666 : test 3666 Bundle0458.v2 (EdenMoment.prices 3666) pk3666.result = true := by decide +kernel
theorem ok3666 : Done EdenMoment.prices 3666 := ⟨Bundle0458.v2,pk3666,check3666⟩

private noncomputable def pk3667 : Packet EdenMoment.prices 3667 Bundle0458.v3 :=
  witness% EdenMoment.prices 3667 Zone458.valid3 Bundle0458.v3
private theorem check3667 : test 3667 Bundle0458.v3 (EdenMoment.prices 3667) pk3667.result = true := by decide +kernel
theorem ok3667 : Done EdenMoment.prices 3667 := ⟨Bundle0458.v3,pk3667,check3667⟩
theorem ready : Complete prices 3664 3668 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3664) (EdenMoment.single ok3665)) (EdenMoment.merge (EdenMoment.single ok3666) (EdenMoment.single ok3667)))
end TiltSeg0916
#print axioms TiltSeg0916.ready
