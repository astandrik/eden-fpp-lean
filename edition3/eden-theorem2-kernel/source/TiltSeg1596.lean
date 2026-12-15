import TiltDB
import TiltImport
import Zone0798
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1596

private noncomputable def pk6384 : Packet EdenMoment.prices 6384 Bundle0798.v0 :=
  witness% EdenMoment.prices 6384 Zone798.valid0 Bundle0798.v0
private theorem check6384 : test 6384 Bundle0798.v0 (EdenMoment.prices 6384) pk6384.result = true := by decide +kernel
theorem ok6384 : Done EdenMoment.prices 6384 := ⟨Bundle0798.v0,pk6384,check6384⟩

private noncomputable def pk6385 : Packet EdenMoment.prices 6385 Bundle0798.v1 :=
  witness% EdenMoment.prices 6385 Zone798.valid1 Bundle0798.v1
private theorem check6385 : test 6385 Bundle0798.v1 (EdenMoment.prices 6385) pk6385.result = true := by decide +kernel
theorem ok6385 : Done EdenMoment.prices 6385 := ⟨Bundle0798.v1,pk6385,check6385⟩

private noncomputable def pk6386 : Packet EdenMoment.prices 6386 Bundle0798.v2 :=
  witness% EdenMoment.prices 6386 Zone798.valid2 Bundle0798.v2
private theorem check6386 : test 6386 Bundle0798.v2 (EdenMoment.prices 6386) pk6386.result = true := by decide +kernel
theorem ok6386 : Done EdenMoment.prices 6386 := ⟨Bundle0798.v2,pk6386,check6386⟩

private noncomputable def pk6387 : Packet EdenMoment.prices 6387 Bundle0798.v3 :=
  witness% EdenMoment.prices 6387 Zone798.valid3 Bundle0798.v3
private theorem check6387 : test 6387 Bundle0798.v3 (EdenMoment.prices 6387) pk6387.result = true := by decide +kernel
theorem ok6387 : Done EdenMoment.prices 6387 := ⟨Bundle0798.v3,pk6387,check6387⟩
theorem ready : Complete prices 6384 6388 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6384) (EdenMoment.single ok6385)) (EdenMoment.merge (EdenMoment.single ok6386) (EdenMoment.single ok6387)))
end TiltSeg1596
#print axioms TiltSeg1596.ready
