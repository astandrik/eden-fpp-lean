import TiltDB
import TiltImport
import Zone0672
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1344

private noncomputable def pk5376 : Packet EdenMoment.prices 5376 Bundle0672.v0 :=
  witness% EdenMoment.prices 5376 Zone672.valid0 Bundle0672.v0
private theorem check5376 : test 5376 Bundle0672.v0 (EdenMoment.prices 5376) pk5376.result = true := by decide +kernel
theorem ok5376 : Done EdenMoment.prices 5376 := ⟨Bundle0672.v0,pk5376,check5376⟩

private noncomputable def pk5377 : Packet EdenMoment.prices 5377 Bundle0672.v1 :=
  witness% EdenMoment.prices 5377 Zone672.valid1 Bundle0672.v1
private theorem check5377 : test 5377 Bundle0672.v1 (EdenMoment.prices 5377) pk5377.result = true := by decide +kernel
theorem ok5377 : Done EdenMoment.prices 5377 := ⟨Bundle0672.v1,pk5377,check5377⟩

private noncomputable def pk5378 : Packet EdenMoment.prices 5378 Bundle0672.v2 :=
  witness% EdenMoment.prices 5378 Zone672.valid2 Bundle0672.v2
private theorem check5378 : test 5378 Bundle0672.v2 (EdenMoment.prices 5378) pk5378.result = true := by decide +kernel
theorem ok5378 : Done EdenMoment.prices 5378 := ⟨Bundle0672.v2,pk5378,check5378⟩

private noncomputable def pk5379 : Packet EdenMoment.prices 5379 Bundle0672.v3 :=
  witness% EdenMoment.prices 5379 Zone672.valid3 Bundle0672.v3
private theorem check5379 : test 5379 Bundle0672.v3 (EdenMoment.prices 5379) pk5379.result = true := by decide +kernel
theorem ok5379 : Done EdenMoment.prices 5379 := ⟨Bundle0672.v3,pk5379,check5379⟩
theorem ready : Complete prices 5376 5380 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5376) (EdenMoment.single ok5377)) (EdenMoment.merge (EdenMoment.single ok5378) (EdenMoment.single ok5379)))
end TiltSeg1344
#print axioms TiltSeg1344.ready
