import TiltDB
import TiltImport
import Zone0640
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1281

private noncomputable def pk5124 : Packet EdenMoment.prices 5124 Bundle0640.v4 :=
  witness% EdenMoment.prices 5124 Zone640.valid4 Bundle0640.v4
private theorem check5124 : test 5124 Bundle0640.v4 (EdenMoment.prices 5124) pk5124.result = true := by decide +kernel
theorem ok5124 : Done EdenMoment.prices 5124 := ⟨Bundle0640.v4,pk5124,check5124⟩

private noncomputable def pk5125 : Packet EdenMoment.prices 5125 Bundle0640.v5 :=
  witness% EdenMoment.prices 5125 Zone640.valid5 Bundle0640.v5
private theorem check5125 : test 5125 Bundle0640.v5 (EdenMoment.prices 5125) pk5125.result = true := by decide +kernel
theorem ok5125 : Done EdenMoment.prices 5125 := ⟨Bundle0640.v5,pk5125,check5125⟩

private noncomputable def pk5126 : Packet EdenMoment.prices 5126 Bundle0640.v6 :=
  witness% EdenMoment.prices 5126 Zone640.valid6 Bundle0640.v6
private theorem check5126 : test 5126 Bundle0640.v6 (EdenMoment.prices 5126) pk5126.result = true := by decide +kernel
theorem ok5126 : Done EdenMoment.prices 5126 := ⟨Bundle0640.v6,pk5126,check5126⟩

private noncomputable def pk5127 : Packet EdenMoment.prices 5127 Bundle0640.v7 :=
  witness% EdenMoment.prices 5127 Zone640.valid7 Bundle0640.v7
private theorem check5127 : test 5127 Bundle0640.v7 (EdenMoment.prices 5127) pk5127.result = true := by decide +kernel
theorem ok5127 : Done EdenMoment.prices 5127 := ⟨Bundle0640.v7,pk5127,check5127⟩
theorem ready : Complete prices 5124 5128 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5124) (EdenMoment.single ok5125)) (EdenMoment.merge (EdenMoment.single ok5126) (EdenMoment.single ok5127)))
end TiltSeg1281
#print axioms TiltSeg1281.ready
