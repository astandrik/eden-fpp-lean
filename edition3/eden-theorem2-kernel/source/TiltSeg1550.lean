import TiltDB
import TiltImport
import Zone0775
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1550

private noncomputable def pk6200 : Packet EdenMoment.prices 6200 Bundle0775.v0 :=
  witness% EdenMoment.prices 6200 Zone775.valid0 Bundle0775.v0
private theorem check6200 : test 6200 Bundle0775.v0 (EdenMoment.prices 6200) pk6200.result = true := by decide +kernel
theorem ok6200 : Done EdenMoment.prices 6200 := ⟨Bundle0775.v0,pk6200,check6200⟩

private noncomputable def pk6201 : Packet EdenMoment.prices 6201 Bundle0775.v1 :=
  witness% EdenMoment.prices 6201 Zone775.valid1 Bundle0775.v1
private theorem check6201 : test 6201 Bundle0775.v1 (EdenMoment.prices 6201) pk6201.result = true := by decide +kernel
theorem ok6201 : Done EdenMoment.prices 6201 := ⟨Bundle0775.v1,pk6201,check6201⟩

private noncomputable def pk6202 : Packet EdenMoment.prices 6202 Bundle0775.v2 :=
  witness% EdenMoment.prices 6202 Zone775.valid2 Bundle0775.v2
private theorem check6202 : test 6202 Bundle0775.v2 (EdenMoment.prices 6202) pk6202.result = true := by decide +kernel
theorem ok6202 : Done EdenMoment.prices 6202 := ⟨Bundle0775.v2,pk6202,check6202⟩

private noncomputable def pk6203 : Packet EdenMoment.prices 6203 Bundle0775.v3 :=
  witness% EdenMoment.prices 6203 Zone775.valid3 Bundle0775.v3
private theorem check6203 : test 6203 Bundle0775.v3 (EdenMoment.prices 6203) pk6203.result = true := by decide +kernel
theorem ok6203 : Done EdenMoment.prices 6203 := ⟨Bundle0775.v3,pk6203,check6203⟩
theorem ready : Complete prices 6200 6204 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6200) (EdenMoment.single ok6201)) (EdenMoment.merge (EdenMoment.single ok6202) (EdenMoment.single ok6203)))
end TiltSeg1550
#print axioms TiltSeg1550.ready
