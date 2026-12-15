import TiltDB
import TiltImport
import Zone0745
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1490

private noncomputable def pk5960 : Packet EdenMoment.prices 5960 Bundle0745.v0 :=
  witness% EdenMoment.prices 5960 Zone745.valid0 Bundle0745.v0
private theorem check5960 : test 5960 Bundle0745.v0 (EdenMoment.prices 5960) pk5960.result = true := by decide +kernel
theorem ok5960 : Done EdenMoment.prices 5960 := ⟨Bundle0745.v0,pk5960,check5960⟩

private noncomputable def pk5961 : Packet EdenMoment.prices 5961 Bundle0745.v1 :=
  witness% EdenMoment.prices 5961 Zone745.valid1 Bundle0745.v1
private theorem check5961 : test 5961 Bundle0745.v1 (EdenMoment.prices 5961) pk5961.result = true := by decide +kernel
theorem ok5961 : Done EdenMoment.prices 5961 := ⟨Bundle0745.v1,pk5961,check5961⟩

private noncomputable def pk5962 : Packet EdenMoment.prices 5962 Bundle0745.v2 :=
  witness% EdenMoment.prices 5962 Zone745.valid2 Bundle0745.v2
private theorem check5962 : test 5962 Bundle0745.v2 (EdenMoment.prices 5962) pk5962.result = true := by decide +kernel
theorem ok5962 : Done EdenMoment.prices 5962 := ⟨Bundle0745.v2,pk5962,check5962⟩

private noncomputable def pk5963 : Packet EdenMoment.prices 5963 Bundle0745.v3 :=
  witness% EdenMoment.prices 5963 Zone745.valid3 Bundle0745.v3
private theorem check5963 : test 5963 Bundle0745.v3 (EdenMoment.prices 5963) pk5963.result = true := by decide +kernel
theorem ok5963 : Done EdenMoment.prices 5963 := ⟨Bundle0745.v3,pk5963,check5963⟩
theorem ready : Complete prices 5960 5964 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5960) (EdenMoment.single ok5961)) (EdenMoment.merge (EdenMoment.single ok5962) (EdenMoment.single ok5963)))
end TiltSeg1490
#print axioms TiltSeg1490.ready
