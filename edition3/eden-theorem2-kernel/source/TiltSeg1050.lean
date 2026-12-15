import TiltDB
import TiltImport
import Zone0525
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1050

private noncomputable def pk4200 : Packet EdenMoment.prices 4200 Bundle0525.v0 :=
  witness% EdenMoment.prices 4200 Zone525.valid0 Bundle0525.v0
private theorem check4200 : test 4200 Bundle0525.v0 (EdenMoment.prices 4200) pk4200.result = true := by decide +kernel
theorem ok4200 : Done EdenMoment.prices 4200 := ⟨Bundle0525.v0,pk4200,check4200⟩

private noncomputable def pk4201 : Packet EdenMoment.prices 4201 Bundle0525.v1 :=
  witness% EdenMoment.prices 4201 Zone525.valid1 Bundle0525.v1
private theorem check4201 : test 4201 Bundle0525.v1 (EdenMoment.prices 4201) pk4201.result = true := by decide +kernel
theorem ok4201 : Done EdenMoment.prices 4201 := ⟨Bundle0525.v1,pk4201,check4201⟩

private noncomputable def pk4202 : Packet EdenMoment.prices 4202 Bundle0525.v2 :=
  witness% EdenMoment.prices 4202 Zone525.valid2 Bundle0525.v2
private theorem check4202 : test 4202 Bundle0525.v2 (EdenMoment.prices 4202) pk4202.result = true := by decide +kernel
theorem ok4202 : Done EdenMoment.prices 4202 := ⟨Bundle0525.v2,pk4202,check4202⟩

private noncomputable def pk4203 : Packet EdenMoment.prices 4203 Bundle0525.v3 :=
  witness% EdenMoment.prices 4203 Zone525.valid3 Bundle0525.v3
private theorem check4203 : test 4203 Bundle0525.v3 (EdenMoment.prices 4203) pk4203.result = true := by decide +kernel
theorem ok4203 : Done EdenMoment.prices 4203 := ⟨Bundle0525.v3,pk4203,check4203⟩
theorem ready : Complete prices 4200 4204 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4200) (EdenMoment.single ok4201)) (EdenMoment.merge (EdenMoment.single ok4202) (EdenMoment.single ok4203)))
end TiltSeg1050
#print axioms TiltSeg1050.ready
