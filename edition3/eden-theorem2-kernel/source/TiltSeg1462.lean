import TiltDB
import TiltImport
import Zone0731
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1462

private noncomputable def pk5848 : Packet EdenMoment.prices 5848 Bundle0731.v0 :=
  witness% EdenMoment.prices 5848 Zone731.valid0 Bundle0731.v0
private theorem check5848 : test 5848 Bundle0731.v0 (EdenMoment.prices 5848) pk5848.result = true := by decide +kernel
theorem ok5848 : Done EdenMoment.prices 5848 := ⟨Bundle0731.v0,pk5848,check5848⟩

private noncomputable def pk5849 : Packet EdenMoment.prices 5849 Bundle0731.v1 :=
  witness% EdenMoment.prices 5849 Zone731.valid1 Bundle0731.v1
private theorem check5849 : test 5849 Bundle0731.v1 (EdenMoment.prices 5849) pk5849.result = true := by decide +kernel
theorem ok5849 : Done EdenMoment.prices 5849 := ⟨Bundle0731.v1,pk5849,check5849⟩

private noncomputable def pk5850 : Packet EdenMoment.prices 5850 Bundle0731.v2 :=
  witness% EdenMoment.prices 5850 Zone731.valid2 Bundle0731.v2
private theorem check5850 : test 5850 Bundle0731.v2 (EdenMoment.prices 5850) pk5850.result = true := by decide +kernel
theorem ok5850 : Done EdenMoment.prices 5850 := ⟨Bundle0731.v2,pk5850,check5850⟩

private noncomputable def pk5851 : Packet EdenMoment.prices 5851 Bundle0731.v3 :=
  witness% EdenMoment.prices 5851 Zone731.valid3 Bundle0731.v3
private theorem check5851 : test 5851 Bundle0731.v3 (EdenMoment.prices 5851) pk5851.result = true := by decide +kernel
theorem ok5851 : Done EdenMoment.prices 5851 := ⟨Bundle0731.v3,pk5851,check5851⟩
theorem ready : Complete prices 5848 5852 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5848) (EdenMoment.single ok5849)) (EdenMoment.merge (EdenMoment.single ok5850) (EdenMoment.single ok5851)))
end TiltSeg1462
#print axioms TiltSeg1462.ready
