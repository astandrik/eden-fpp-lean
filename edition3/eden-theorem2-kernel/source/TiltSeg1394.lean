import TiltDB
import TiltImport
import Zone0697
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1394

private noncomputable def pk5576 : Packet EdenMoment.prices 5576 Bundle0697.v0 :=
  witness% EdenMoment.prices 5576 Zone697.valid0 Bundle0697.v0
private theorem check5576 : test 5576 Bundle0697.v0 (EdenMoment.prices 5576) pk5576.result = true := by decide +kernel
theorem ok5576 : Done EdenMoment.prices 5576 := ⟨Bundle0697.v0,pk5576,check5576⟩

private noncomputable def pk5577 : Packet EdenMoment.prices 5577 Bundle0697.v1 :=
  witness% EdenMoment.prices 5577 Zone697.valid1 Bundle0697.v1
private theorem check5577 : test 5577 Bundle0697.v1 (EdenMoment.prices 5577) pk5577.result = true := by decide +kernel
theorem ok5577 : Done EdenMoment.prices 5577 := ⟨Bundle0697.v1,pk5577,check5577⟩

private noncomputable def pk5578 : Packet EdenMoment.prices 5578 Bundle0697.v2 :=
  witness% EdenMoment.prices 5578 Zone697.valid2 Bundle0697.v2
private theorem check5578 : test 5578 Bundle0697.v2 (EdenMoment.prices 5578) pk5578.result = true := by decide +kernel
theorem ok5578 : Done EdenMoment.prices 5578 := ⟨Bundle0697.v2,pk5578,check5578⟩

private noncomputable def pk5579 : Packet EdenMoment.prices 5579 Bundle0697.v3 :=
  witness% EdenMoment.prices 5579 Zone697.valid3 Bundle0697.v3
private theorem check5579 : test 5579 Bundle0697.v3 (EdenMoment.prices 5579) pk5579.result = true := by decide +kernel
theorem ok5579 : Done EdenMoment.prices 5579 := ⟨Bundle0697.v3,pk5579,check5579⟩
theorem ready : Complete prices 5576 5580 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5576) (EdenMoment.single ok5577)) (EdenMoment.merge (EdenMoment.single ok5578) (EdenMoment.single ok5579)))
end TiltSeg1394
#print axioms TiltSeg1394.ready
