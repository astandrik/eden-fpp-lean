import TiltDB
import TiltImport
import Zone0680
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1360

private noncomputable def pk5440 : Packet EdenMoment.prices 5440 Bundle0680.v0 :=
  witness% EdenMoment.prices 5440 Zone680.valid0 Bundle0680.v0
private theorem check5440 : test 5440 Bundle0680.v0 (EdenMoment.prices 5440) pk5440.result = true := by decide +kernel
theorem ok5440 : Done EdenMoment.prices 5440 := ⟨Bundle0680.v0,pk5440,check5440⟩

private noncomputable def pk5441 : Packet EdenMoment.prices 5441 Bundle0680.v1 :=
  witness% EdenMoment.prices 5441 Zone680.valid1 Bundle0680.v1
private theorem check5441 : test 5441 Bundle0680.v1 (EdenMoment.prices 5441) pk5441.result = true := by decide +kernel
theorem ok5441 : Done EdenMoment.prices 5441 := ⟨Bundle0680.v1,pk5441,check5441⟩

private noncomputable def pk5442 : Packet EdenMoment.prices 5442 Bundle0680.v2 :=
  witness% EdenMoment.prices 5442 Zone680.valid2 Bundle0680.v2
private theorem check5442 : test 5442 Bundle0680.v2 (EdenMoment.prices 5442) pk5442.result = true := by decide +kernel
theorem ok5442 : Done EdenMoment.prices 5442 := ⟨Bundle0680.v2,pk5442,check5442⟩

private noncomputable def pk5443 : Packet EdenMoment.prices 5443 Bundle0680.v3 :=
  witness% EdenMoment.prices 5443 Zone680.valid3 Bundle0680.v3
private theorem check5443 : test 5443 Bundle0680.v3 (EdenMoment.prices 5443) pk5443.result = true := by decide +kernel
theorem ok5443 : Done EdenMoment.prices 5443 := ⟨Bundle0680.v3,pk5443,check5443⟩
theorem ready : Complete prices 5440 5444 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5440) (EdenMoment.single ok5441)) (EdenMoment.merge (EdenMoment.single ok5442) (EdenMoment.single ok5443)))
end TiltSeg1360
#print axioms TiltSeg1360.ready
