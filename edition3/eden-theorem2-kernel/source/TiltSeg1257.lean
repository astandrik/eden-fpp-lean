import TiltDB
import TiltImport
import Zone0628
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1257

private noncomputable def pk5028 : Packet EdenMoment.prices 5028 Bundle0628.v4 :=
  witness% EdenMoment.prices 5028 Zone628.valid4 Bundle0628.v4
private theorem check5028 : test 5028 Bundle0628.v4 (EdenMoment.prices 5028) pk5028.result = true := by decide +kernel
theorem ok5028 : Done EdenMoment.prices 5028 := ⟨Bundle0628.v4,pk5028,check5028⟩

private noncomputable def pk5029 : Packet EdenMoment.prices 5029 Bundle0628.v5 :=
  witness% EdenMoment.prices 5029 Zone628.valid5 Bundle0628.v5
private theorem check5029 : test 5029 Bundle0628.v5 (EdenMoment.prices 5029) pk5029.result = true := by decide +kernel
theorem ok5029 : Done EdenMoment.prices 5029 := ⟨Bundle0628.v5,pk5029,check5029⟩

private noncomputable def pk5030 : Packet EdenMoment.prices 5030 Bundle0628.v6 :=
  witness% EdenMoment.prices 5030 Zone628.valid6 Bundle0628.v6
private theorem check5030 : test 5030 Bundle0628.v6 (EdenMoment.prices 5030) pk5030.result = true := by decide +kernel
theorem ok5030 : Done EdenMoment.prices 5030 := ⟨Bundle0628.v6,pk5030,check5030⟩

private noncomputable def pk5031 : Packet EdenMoment.prices 5031 Bundle0628.v7 :=
  witness% EdenMoment.prices 5031 Zone628.valid7 Bundle0628.v7
private theorem check5031 : test 5031 Bundle0628.v7 (EdenMoment.prices 5031) pk5031.result = true := by decide +kernel
theorem ok5031 : Done EdenMoment.prices 5031 := ⟨Bundle0628.v7,pk5031,check5031⟩
theorem ready : Complete prices 5028 5032 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5028) (EdenMoment.single ok5029)) (EdenMoment.merge (EdenMoment.single ok5030) (EdenMoment.single ok5031)))
end TiltSeg1257
#print axioms TiltSeg1257.ready
