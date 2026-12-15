import TiltDB
import TiltImport
import Zone0057
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0114

private noncomputable def pk456 : Packet EdenMoment.prices 456 Bundle0057.v0 :=
  witness% EdenMoment.prices 456 Zone57.valid0 Bundle0057.v0
private theorem check456 : test 456 Bundle0057.v0 (EdenMoment.prices 456) pk456.result = true := by decide +kernel
theorem ok456 : Done EdenMoment.prices 456 := ⟨Bundle0057.v0,pk456,check456⟩

private noncomputable def pk457 : Packet EdenMoment.prices 457 Bundle0057.v1 :=
  witness% EdenMoment.prices 457 Zone57.valid1 Bundle0057.v1
private theorem check457 : test 457 Bundle0057.v1 (EdenMoment.prices 457) pk457.result = true := by decide +kernel
theorem ok457 : Done EdenMoment.prices 457 := ⟨Bundle0057.v1,pk457,check457⟩

private noncomputable def pk458 : Packet EdenMoment.prices 458 Bundle0057.v2 :=
  witness% EdenMoment.prices 458 Zone57.valid2 Bundle0057.v2
private theorem check458 : test 458 Bundle0057.v2 (EdenMoment.prices 458) pk458.result = true := by decide +kernel
theorem ok458 : Done EdenMoment.prices 458 := ⟨Bundle0057.v2,pk458,check458⟩

private noncomputable def pk459 : Packet EdenMoment.prices 459 Bundle0057.v3 :=
  witness% EdenMoment.prices 459 Zone57.valid3 Bundle0057.v3
private theorem check459 : test 459 Bundle0057.v3 (EdenMoment.prices 459) pk459.result = true := by decide +kernel
theorem ok459 : Done EdenMoment.prices 459 := ⟨Bundle0057.v3,pk459,check459⟩
theorem ready : Complete prices 456 460 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok456) (EdenMoment.single ok457)) (EdenMoment.merge (EdenMoment.single ok458) (EdenMoment.single ok459)))
end TiltSeg0114
#print axioms TiltSeg0114.ready
