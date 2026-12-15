import TiltDB
import TiltImport
import Zone0625
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1250

private noncomputable def pk5000 : Packet EdenMoment.prices 5000 Bundle0625.v0 :=
  witness% EdenMoment.prices 5000 Zone625.valid0 Bundle0625.v0
private theorem check5000 : test 5000 Bundle0625.v0 (EdenMoment.prices 5000) pk5000.result = true := by decide +kernel
theorem ok5000 : Done EdenMoment.prices 5000 := ⟨Bundle0625.v0,pk5000,check5000⟩

private noncomputable def pk5001 : Packet EdenMoment.prices 5001 Bundle0625.v1 :=
  witness% EdenMoment.prices 5001 Zone625.valid1 Bundle0625.v1
private theorem check5001 : test 5001 Bundle0625.v1 (EdenMoment.prices 5001) pk5001.result = true := by decide +kernel
theorem ok5001 : Done EdenMoment.prices 5001 := ⟨Bundle0625.v1,pk5001,check5001⟩

private noncomputable def pk5002 : Packet EdenMoment.prices 5002 Bundle0625.v2 :=
  witness% EdenMoment.prices 5002 Zone625.valid2 Bundle0625.v2
private theorem check5002 : test 5002 Bundle0625.v2 (EdenMoment.prices 5002) pk5002.result = true := by decide +kernel
theorem ok5002 : Done EdenMoment.prices 5002 := ⟨Bundle0625.v2,pk5002,check5002⟩

private noncomputable def pk5003 : Packet EdenMoment.prices 5003 Bundle0625.v3 :=
  witness% EdenMoment.prices 5003 Zone625.valid3 Bundle0625.v3
private theorem check5003 : test 5003 Bundle0625.v3 (EdenMoment.prices 5003) pk5003.result = true := by decide +kernel
theorem ok5003 : Done EdenMoment.prices 5003 := ⟨Bundle0625.v3,pk5003,check5003⟩
theorem ready : Complete prices 5000 5004 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5000) (EdenMoment.single ok5001)) (EdenMoment.merge (EdenMoment.single ok5002) (EdenMoment.single ok5003)))
end TiltSeg1250
#print axioms TiltSeg1250.ready
