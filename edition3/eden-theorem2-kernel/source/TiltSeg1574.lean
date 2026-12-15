import TiltDB
import TiltImport
import Zone0787
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1574

private noncomputable def pk6296 : Packet EdenMoment.prices 6296 Bundle0787.v0 :=
  witness% EdenMoment.prices 6296 Zone787.valid0 Bundle0787.v0
private theorem check6296 : test 6296 Bundle0787.v0 (EdenMoment.prices 6296) pk6296.result = true := by decide +kernel
theorem ok6296 : Done EdenMoment.prices 6296 := ⟨Bundle0787.v0,pk6296,check6296⟩

private noncomputable def pk6297 : Packet EdenMoment.prices 6297 Bundle0787.v1 :=
  witness% EdenMoment.prices 6297 Zone787.valid1 Bundle0787.v1
private theorem check6297 : test 6297 Bundle0787.v1 (EdenMoment.prices 6297) pk6297.result = true := by decide +kernel
theorem ok6297 : Done EdenMoment.prices 6297 := ⟨Bundle0787.v1,pk6297,check6297⟩

private noncomputable def pk6298 : Packet EdenMoment.prices 6298 Bundle0787.v2 :=
  witness% EdenMoment.prices 6298 Zone787.valid2 Bundle0787.v2
private theorem check6298 : test 6298 Bundle0787.v2 (EdenMoment.prices 6298) pk6298.result = true := by decide +kernel
theorem ok6298 : Done EdenMoment.prices 6298 := ⟨Bundle0787.v2,pk6298,check6298⟩

private noncomputable def pk6299 : Packet EdenMoment.prices 6299 Bundle0787.v3 :=
  witness% EdenMoment.prices 6299 Zone787.valid3 Bundle0787.v3
private theorem check6299 : test 6299 Bundle0787.v3 (EdenMoment.prices 6299) pk6299.result = true := by decide +kernel
theorem ok6299 : Done EdenMoment.prices 6299 := ⟨Bundle0787.v3,pk6299,check6299⟩
theorem ready : Complete prices 6296 6300 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6296) (EdenMoment.single ok6297)) (EdenMoment.merge (EdenMoment.single ok6298) (EdenMoment.single ok6299)))
end TiltSeg1574
#print axioms TiltSeg1574.ready
