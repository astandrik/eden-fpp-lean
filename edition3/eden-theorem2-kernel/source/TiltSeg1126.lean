import TiltDB
import TiltImport
import Zone0563
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1126

private noncomputable def pk4504 : Packet EdenMoment.prices 4504 Bundle0563.v0 :=
  witness% EdenMoment.prices 4504 Zone563.valid0 Bundle0563.v0
private theorem check4504 : test 4504 Bundle0563.v0 (EdenMoment.prices 4504) pk4504.result = true := by decide +kernel
theorem ok4504 : Done EdenMoment.prices 4504 := ⟨Bundle0563.v0,pk4504,check4504⟩

private noncomputable def pk4505 : Packet EdenMoment.prices 4505 Bundle0563.v1 :=
  witness% EdenMoment.prices 4505 Zone563.valid1 Bundle0563.v1
private theorem check4505 : test 4505 Bundle0563.v1 (EdenMoment.prices 4505) pk4505.result = true := by decide +kernel
theorem ok4505 : Done EdenMoment.prices 4505 := ⟨Bundle0563.v1,pk4505,check4505⟩

private noncomputable def pk4506 : Packet EdenMoment.prices 4506 Bundle0563.v2 :=
  witness% EdenMoment.prices 4506 Zone563.valid2 Bundle0563.v2
private theorem check4506 : test 4506 Bundle0563.v2 (EdenMoment.prices 4506) pk4506.result = true := by decide +kernel
theorem ok4506 : Done EdenMoment.prices 4506 := ⟨Bundle0563.v2,pk4506,check4506⟩

private noncomputable def pk4507 : Packet EdenMoment.prices 4507 Bundle0563.v3 :=
  witness% EdenMoment.prices 4507 Zone563.valid3 Bundle0563.v3
private theorem check4507 : test 4507 Bundle0563.v3 (EdenMoment.prices 4507) pk4507.result = true := by decide +kernel
theorem ok4507 : Done EdenMoment.prices 4507 := ⟨Bundle0563.v3,pk4507,check4507⟩
theorem ready : Complete prices 4504 4508 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4504) (EdenMoment.single ok4505)) (EdenMoment.merge (EdenMoment.single ok4506) (EdenMoment.single ok4507)))
end TiltSeg1126
#print axioms TiltSeg1126.ready
