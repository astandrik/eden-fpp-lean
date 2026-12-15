import TiltDB
import TiltImport
import Zone0662
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1324

private noncomputable def pk5296 : Packet EdenMoment.prices 5296 Bundle0662.v0 :=
  witness% EdenMoment.prices 5296 Zone662.valid0 Bundle0662.v0
private theorem check5296 : test 5296 Bundle0662.v0 (EdenMoment.prices 5296) pk5296.result = true := by decide +kernel
theorem ok5296 : Done EdenMoment.prices 5296 := ⟨Bundle0662.v0,pk5296,check5296⟩

private noncomputable def pk5297 : Packet EdenMoment.prices 5297 Bundle0662.v1 :=
  witness% EdenMoment.prices 5297 Zone662.valid1 Bundle0662.v1
private theorem check5297 : test 5297 Bundle0662.v1 (EdenMoment.prices 5297) pk5297.result = true := by decide +kernel
theorem ok5297 : Done EdenMoment.prices 5297 := ⟨Bundle0662.v1,pk5297,check5297⟩

private noncomputable def pk5298 : Packet EdenMoment.prices 5298 Bundle0662.v2 :=
  witness% EdenMoment.prices 5298 Zone662.valid2 Bundle0662.v2
private theorem check5298 : test 5298 Bundle0662.v2 (EdenMoment.prices 5298) pk5298.result = true := by decide +kernel
theorem ok5298 : Done EdenMoment.prices 5298 := ⟨Bundle0662.v2,pk5298,check5298⟩

private noncomputable def pk5299 : Packet EdenMoment.prices 5299 Bundle0662.v3 :=
  witness% EdenMoment.prices 5299 Zone662.valid3 Bundle0662.v3
private theorem check5299 : test 5299 Bundle0662.v3 (EdenMoment.prices 5299) pk5299.result = true := by decide +kernel
theorem ok5299 : Done EdenMoment.prices 5299 := ⟨Bundle0662.v3,pk5299,check5299⟩
theorem ready : Complete prices 5296 5300 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5296) (EdenMoment.single ok5297)) (EdenMoment.merge (EdenMoment.single ok5298) (EdenMoment.single ok5299)))
end TiltSeg1324
#print axioms TiltSeg1324.ready
