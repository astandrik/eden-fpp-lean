import TiltDB
import TiltImport
import Zone0787
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1575

private noncomputable def pk6300 : Packet EdenMoment.prices 6300 Bundle0787.v4 :=
  witness% EdenMoment.prices 6300 Zone787.valid4 Bundle0787.v4
private theorem check6300 : test 6300 Bundle0787.v4 (EdenMoment.prices 6300) pk6300.result = true := by decide +kernel
theorem ok6300 : Done EdenMoment.prices 6300 := ⟨Bundle0787.v4,pk6300,check6300⟩

private noncomputable def pk6301 : Packet EdenMoment.prices 6301 Bundle0787.v5 :=
  witness% EdenMoment.prices 6301 Zone787.valid5 Bundle0787.v5
private theorem check6301 : test 6301 Bundle0787.v5 (EdenMoment.prices 6301) pk6301.result = true := by decide +kernel
theorem ok6301 : Done EdenMoment.prices 6301 := ⟨Bundle0787.v5,pk6301,check6301⟩

private noncomputable def pk6302 : Packet EdenMoment.prices 6302 Bundle0787.v6 :=
  witness% EdenMoment.prices 6302 Zone787.valid6 Bundle0787.v6
private theorem check6302 : test 6302 Bundle0787.v6 (EdenMoment.prices 6302) pk6302.result = true := by decide +kernel
theorem ok6302 : Done EdenMoment.prices 6302 := ⟨Bundle0787.v6,pk6302,check6302⟩

private noncomputable def pk6303 : Packet EdenMoment.prices 6303 Bundle0787.v7 :=
  witness% EdenMoment.prices 6303 Zone787.valid7 Bundle0787.v7
private theorem check6303 : test 6303 Bundle0787.v7 (EdenMoment.prices 6303) pk6303.result = true := by decide +kernel
theorem ok6303 : Done EdenMoment.prices 6303 := ⟨Bundle0787.v7,pk6303,check6303⟩
theorem ready : Complete prices 6300 6304 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6300) (EdenMoment.single ok6301)) (EdenMoment.merge (EdenMoment.single ok6302) (EdenMoment.single ok6303)))
end TiltSeg1575
#print axioms TiltSeg1575.ready
