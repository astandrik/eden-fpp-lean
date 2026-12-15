import TiltDB
import TiltImport
import Zone0810
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1620

private noncomputable def pk6480 : Packet EdenMoment.prices 6480 Bundle0810.v0 :=
  witness% EdenMoment.prices 6480 Zone810.valid0 Bundle0810.v0
private theorem check6480 : test 6480 Bundle0810.v0 (EdenMoment.prices 6480) pk6480.result = true := by decide +kernel
theorem ok6480 : Done EdenMoment.prices 6480 := ⟨Bundle0810.v0,pk6480,check6480⟩

private noncomputable def pk6481 : Packet EdenMoment.prices 6481 Bundle0810.v1 :=
  witness% EdenMoment.prices 6481 Zone810.valid1 Bundle0810.v1
private theorem check6481 : test 6481 Bundle0810.v1 (EdenMoment.prices 6481) pk6481.result = true := by decide +kernel
theorem ok6481 : Done EdenMoment.prices 6481 := ⟨Bundle0810.v1,pk6481,check6481⟩

private noncomputable def pk6482 : Packet EdenMoment.prices 6482 Bundle0810.v2 :=
  witness% EdenMoment.prices 6482 Zone810.valid2 Bundle0810.v2
private theorem check6482 : test 6482 Bundle0810.v2 (EdenMoment.prices 6482) pk6482.result = true := by decide +kernel
theorem ok6482 : Done EdenMoment.prices 6482 := ⟨Bundle0810.v2,pk6482,check6482⟩

private noncomputable def pk6483 : Packet EdenMoment.prices 6483 Bundle0810.v3 :=
  witness% EdenMoment.prices 6483 Zone810.valid3 Bundle0810.v3
private theorem check6483 : test 6483 Bundle0810.v3 (EdenMoment.prices 6483) pk6483.result = true := by decide +kernel
theorem ok6483 : Done EdenMoment.prices 6483 := ⟨Bundle0810.v3,pk6483,check6483⟩
theorem ready : Complete prices 6480 6484 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6480) (EdenMoment.single ok6481)) (EdenMoment.merge (EdenMoment.single ok6482) (EdenMoment.single ok6483)))
end TiltSeg1620
#print axioms TiltSeg1620.ready
