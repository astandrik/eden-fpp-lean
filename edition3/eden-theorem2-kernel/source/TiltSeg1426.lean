import TiltDB
import TiltImport
import Zone0713
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1426

private noncomputable def pk5704 : Packet EdenMoment.prices 5704 Bundle0713.v0 :=
  witness% EdenMoment.prices 5704 Zone713.valid0 Bundle0713.v0
private theorem check5704 : test 5704 Bundle0713.v0 (EdenMoment.prices 5704) pk5704.result = true := by decide +kernel
theorem ok5704 : Done EdenMoment.prices 5704 := ⟨Bundle0713.v0,pk5704,check5704⟩

private noncomputable def pk5705 : Packet EdenMoment.prices 5705 Bundle0713.v1 :=
  witness% EdenMoment.prices 5705 Zone713.valid1 Bundle0713.v1
private theorem check5705 : test 5705 Bundle0713.v1 (EdenMoment.prices 5705) pk5705.result = true := by decide +kernel
theorem ok5705 : Done EdenMoment.prices 5705 := ⟨Bundle0713.v1,pk5705,check5705⟩

private noncomputable def pk5706 : Packet EdenMoment.prices 5706 Bundle0713.v2 :=
  witness% EdenMoment.prices 5706 Zone713.valid2 Bundle0713.v2
private theorem check5706 : test 5706 Bundle0713.v2 (EdenMoment.prices 5706) pk5706.result = true := by decide +kernel
theorem ok5706 : Done EdenMoment.prices 5706 := ⟨Bundle0713.v2,pk5706,check5706⟩

private noncomputable def pk5707 : Packet EdenMoment.prices 5707 Bundle0713.v3 :=
  witness% EdenMoment.prices 5707 Zone713.valid3 Bundle0713.v3
private theorem check5707 : test 5707 Bundle0713.v3 (EdenMoment.prices 5707) pk5707.result = true := by decide +kernel
theorem ok5707 : Done EdenMoment.prices 5707 := ⟨Bundle0713.v3,pk5707,check5707⟩
theorem ready : Complete prices 5704 5708 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5704) (EdenMoment.single ok5705)) (EdenMoment.merge (EdenMoment.single ok5706) (EdenMoment.single ok5707)))
end TiltSeg1426
#print axioms TiltSeg1426.ready
