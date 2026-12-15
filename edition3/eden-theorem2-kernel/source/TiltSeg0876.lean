import TiltDB
import TiltImport
import Zone0438
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0876

private noncomputable def pk3504 : Packet EdenMoment.prices 3504 Bundle0438.v0 :=
  witness% EdenMoment.prices 3504 Zone438.valid0 Bundle0438.v0
private theorem check3504 : test 3504 Bundle0438.v0 (EdenMoment.prices 3504) pk3504.result = true := by decide +kernel
theorem ok3504 : Done EdenMoment.prices 3504 := ⟨Bundle0438.v0,pk3504,check3504⟩

private noncomputable def pk3505 : Packet EdenMoment.prices 3505 Bundle0438.v1 :=
  witness% EdenMoment.prices 3505 Zone438.valid1 Bundle0438.v1
private theorem check3505 : test 3505 Bundle0438.v1 (EdenMoment.prices 3505) pk3505.result = true := by decide +kernel
theorem ok3505 : Done EdenMoment.prices 3505 := ⟨Bundle0438.v1,pk3505,check3505⟩

private noncomputable def pk3506 : Packet EdenMoment.prices 3506 Bundle0438.v2 :=
  witness% EdenMoment.prices 3506 Zone438.valid2 Bundle0438.v2
private theorem check3506 : test 3506 Bundle0438.v2 (EdenMoment.prices 3506) pk3506.result = true := by decide +kernel
theorem ok3506 : Done EdenMoment.prices 3506 := ⟨Bundle0438.v2,pk3506,check3506⟩

private noncomputable def pk3507 : Packet EdenMoment.prices 3507 Bundle0438.v3 :=
  witness% EdenMoment.prices 3507 Zone438.valid3 Bundle0438.v3
private theorem check3507 : test 3507 Bundle0438.v3 (EdenMoment.prices 3507) pk3507.result = true := by decide +kernel
theorem ok3507 : Done EdenMoment.prices 3507 := ⟨Bundle0438.v3,pk3507,check3507⟩
theorem ready : Complete prices 3504 3508 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3504) (EdenMoment.single ok3505)) (EdenMoment.merge (EdenMoment.single ok3506) (EdenMoment.single ok3507)))
end TiltSeg0876
#print axioms TiltSeg0876.ready
