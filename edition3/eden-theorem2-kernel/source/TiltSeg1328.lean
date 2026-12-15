import TiltDB
import TiltImport
import Zone0664
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1328

private noncomputable def pk5312 : Packet EdenMoment.prices 5312 Bundle0664.v0 :=
  witness% EdenMoment.prices 5312 Zone664.valid0 Bundle0664.v0
private theorem check5312 : test 5312 Bundle0664.v0 (EdenMoment.prices 5312) pk5312.result = true := by decide +kernel
theorem ok5312 : Done EdenMoment.prices 5312 := ⟨Bundle0664.v0,pk5312,check5312⟩

private noncomputable def pk5313 : Packet EdenMoment.prices 5313 Bundle0664.v1 :=
  witness% EdenMoment.prices 5313 Zone664.valid1 Bundle0664.v1
private theorem check5313 : test 5313 Bundle0664.v1 (EdenMoment.prices 5313) pk5313.result = true := by decide +kernel
theorem ok5313 : Done EdenMoment.prices 5313 := ⟨Bundle0664.v1,pk5313,check5313⟩

private noncomputable def pk5314 : Packet EdenMoment.prices 5314 Bundle0664.v2 :=
  witness% EdenMoment.prices 5314 Zone664.valid2 Bundle0664.v2
private theorem check5314 : test 5314 Bundle0664.v2 (EdenMoment.prices 5314) pk5314.result = true := by decide +kernel
theorem ok5314 : Done EdenMoment.prices 5314 := ⟨Bundle0664.v2,pk5314,check5314⟩

private noncomputable def pk5315 : Packet EdenMoment.prices 5315 Bundle0664.v3 :=
  witness% EdenMoment.prices 5315 Zone664.valid3 Bundle0664.v3
private theorem check5315 : test 5315 Bundle0664.v3 (EdenMoment.prices 5315) pk5315.result = true := by decide +kernel
theorem ok5315 : Done EdenMoment.prices 5315 := ⟨Bundle0664.v3,pk5315,check5315⟩
theorem ready : Complete prices 5312 5316 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5312) (EdenMoment.single ok5313)) (EdenMoment.merge (EdenMoment.single ok5314) (EdenMoment.single ok5315)))
end TiltSeg1328
#print axioms TiltSeg1328.ready
