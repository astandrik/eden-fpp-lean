import TiltDB
import TiltImport
import Zone0767
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1534

private noncomputable def pk6136 : Packet EdenMoment.prices 6136 Bundle0767.v0 :=
  witness% EdenMoment.prices 6136 Zone767.valid0 Bundle0767.v0
private theorem check6136 : test 6136 Bundle0767.v0 (EdenMoment.prices 6136) pk6136.result = true := by decide +kernel
theorem ok6136 : Done EdenMoment.prices 6136 := ⟨Bundle0767.v0,pk6136,check6136⟩

private noncomputable def pk6137 : Packet EdenMoment.prices 6137 Bundle0767.v1 :=
  witness% EdenMoment.prices 6137 Zone767.valid1 Bundle0767.v1
private theorem check6137 : test 6137 Bundle0767.v1 (EdenMoment.prices 6137) pk6137.result = true := by decide +kernel
theorem ok6137 : Done EdenMoment.prices 6137 := ⟨Bundle0767.v1,pk6137,check6137⟩

private noncomputable def pk6138 : Packet EdenMoment.prices 6138 Bundle0767.v2 :=
  witness% EdenMoment.prices 6138 Zone767.valid2 Bundle0767.v2
private theorem check6138 : test 6138 Bundle0767.v2 (EdenMoment.prices 6138) pk6138.result = true := by decide +kernel
theorem ok6138 : Done EdenMoment.prices 6138 := ⟨Bundle0767.v2,pk6138,check6138⟩

private noncomputable def pk6139 : Packet EdenMoment.prices 6139 Bundle0767.v3 :=
  witness% EdenMoment.prices 6139 Zone767.valid3 Bundle0767.v3
private theorem check6139 : test 6139 Bundle0767.v3 (EdenMoment.prices 6139) pk6139.result = true := by decide +kernel
theorem ok6139 : Done EdenMoment.prices 6139 := ⟨Bundle0767.v3,pk6139,check6139⟩
theorem ready : Complete prices 6136 6140 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6136) (EdenMoment.single ok6137)) (EdenMoment.merge (EdenMoment.single ok6138) (EdenMoment.single ok6139)))
end TiltSeg1534
#print axioms TiltSeg1534.ready
