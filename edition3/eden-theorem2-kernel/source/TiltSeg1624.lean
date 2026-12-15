import TiltDB
import TiltImport
import Zone0812
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1624

private noncomputable def pk6496 : Packet EdenMoment.prices 6496 Bundle0812.v0 :=
  witness% EdenMoment.prices 6496 Zone812.valid0 Bundle0812.v0
private theorem check6496 : test 6496 Bundle0812.v0 (EdenMoment.prices 6496) pk6496.result = true := by decide +kernel
theorem ok6496 : Done EdenMoment.prices 6496 := ⟨Bundle0812.v0,pk6496,check6496⟩

private noncomputable def pk6497 : Packet EdenMoment.prices 6497 Bundle0812.v1 :=
  witness% EdenMoment.prices 6497 Zone812.valid1 Bundle0812.v1
private theorem check6497 : test 6497 Bundle0812.v1 (EdenMoment.prices 6497) pk6497.result = true := by decide +kernel
theorem ok6497 : Done EdenMoment.prices 6497 := ⟨Bundle0812.v1,pk6497,check6497⟩

private noncomputable def pk6498 : Packet EdenMoment.prices 6498 Bundle0812.v2 :=
  witness% EdenMoment.prices 6498 Zone812.valid2 Bundle0812.v2
private theorem check6498 : test 6498 Bundle0812.v2 (EdenMoment.prices 6498) pk6498.result = true := by decide +kernel
theorem ok6498 : Done EdenMoment.prices 6498 := ⟨Bundle0812.v2,pk6498,check6498⟩

private noncomputable def pk6499 : Packet EdenMoment.prices 6499 Bundle0812.v3 :=
  witness% EdenMoment.prices 6499 Zone812.valid3 Bundle0812.v3
private theorem check6499 : test 6499 Bundle0812.v3 (EdenMoment.prices 6499) pk6499.result = true := by decide +kernel
theorem ok6499 : Done EdenMoment.prices 6499 := ⟨Bundle0812.v3,pk6499,check6499⟩
theorem ready : Complete prices 6496 6500 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6496) (EdenMoment.single ok6497)) (EdenMoment.merge (EdenMoment.single ok6498) (EdenMoment.single ok6499)))
end TiltSeg1624
#print axioms TiltSeg1624.ready
