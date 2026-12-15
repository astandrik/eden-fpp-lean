import TiltDB
import TiltImport
import Zone0462
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0924

private noncomputable def pk3696 : Packet EdenMoment.prices 3696 Bundle0462.v0 :=
  witness% EdenMoment.prices 3696 Zone462.valid0 Bundle0462.v0
private theorem check3696 : test 3696 Bundle0462.v0 (EdenMoment.prices 3696) pk3696.result = true := by decide +kernel
theorem ok3696 : Done EdenMoment.prices 3696 := ⟨Bundle0462.v0,pk3696,check3696⟩

private noncomputable def pk3697 : Packet EdenMoment.prices 3697 Bundle0462.v1 :=
  witness% EdenMoment.prices 3697 Zone462.valid1 Bundle0462.v1
private theorem check3697 : test 3697 Bundle0462.v1 (EdenMoment.prices 3697) pk3697.result = true := by decide +kernel
theorem ok3697 : Done EdenMoment.prices 3697 := ⟨Bundle0462.v1,pk3697,check3697⟩

private noncomputable def pk3698 : Packet EdenMoment.prices 3698 Bundle0462.v2 :=
  witness% EdenMoment.prices 3698 Zone462.valid2 Bundle0462.v2
private theorem check3698 : test 3698 Bundle0462.v2 (EdenMoment.prices 3698) pk3698.result = true := by decide +kernel
theorem ok3698 : Done EdenMoment.prices 3698 := ⟨Bundle0462.v2,pk3698,check3698⟩

private noncomputable def pk3699 : Packet EdenMoment.prices 3699 Bundle0462.v3 :=
  witness% EdenMoment.prices 3699 Zone462.valid3 Bundle0462.v3
private theorem check3699 : test 3699 Bundle0462.v3 (EdenMoment.prices 3699) pk3699.result = true := by decide +kernel
theorem ok3699 : Done EdenMoment.prices 3699 := ⟨Bundle0462.v3,pk3699,check3699⟩
theorem ready : Complete prices 3696 3700 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3696) (EdenMoment.single ok3697)) (EdenMoment.merge (EdenMoment.single ok3698) (EdenMoment.single ok3699)))
end TiltSeg0924
#print axioms TiltSeg0924.ready
