import TiltDB
import TiltImport
import Zone0517
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1034

private noncomputable def pk4136 : Packet EdenMoment.prices 4136 Bundle0517.v0 :=
  witness% EdenMoment.prices 4136 Zone517.valid0 Bundle0517.v0
private theorem check4136 : test 4136 Bundle0517.v0 (EdenMoment.prices 4136) pk4136.result = true := by decide +kernel
theorem ok4136 : Done EdenMoment.prices 4136 := ⟨Bundle0517.v0,pk4136,check4136⟩

private noncomputable def pk4137 : Packet EdenMoment.prices 4137 Bundle0517.v1 :=
  witness% EdenMoment.prices 4137 Zone517.valid1 Bundle0517.v1
private theorem check4137 : test 4137 Bundle0517.v1 (EdenMoment.prices 4137) pk4137.result = true := by decide +kernel
theorem ok4137 : Done EdenMoment.prices 4137 := ⟨Bundle0517.v1,pk4137,check4137⟩

private noncomputable def pk4138 : Packet EdenMoment.prices 4138 Bundle0517.v2 :=
  witness% EdenMoment.prices 4138 Zone517.valid2 Bundle0517.v2
private theorem check4138 : test 4138 Bundle0517.v2 (EdenMoment.prices 4138) pk4138.result = true := by decide +kernel
theorem ok4138 : Done EdenMoment.prices 4138 := ⟨Bundle0517.v2,pk4138,check4138⟩

private noncomputable def pk4139 : Packet EdenMoment.prices 4139 Bundle0517.v3 :=
  witness% EdenMoment.prices 4139 Zone517.valid3 Bundle0517.v3
private theorem check4139 : test 4139 Bundle0517.v3 (EdenMoment.prices 4139) pk4139.result = true := by decide +kernel
theorem ok4139 : Done EdenMoment.prices 4139 := ⟨Bundle0517.v3,pk4139,check4139⟩
theorem ready : Complete prices 4136 4140 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4136) (EdenMoment.single ok4137)) (EdenMoment.merge (EdenMoment.single ok4138) (EdenMoment.single ok4139)))
end TiltSeg1034
#print axioms TiltSeg1034.ready
