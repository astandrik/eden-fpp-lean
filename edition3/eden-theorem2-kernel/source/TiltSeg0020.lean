import TiltDB
import TiltImport
import Zone0010
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0020

private noncomputable def pk80 : Packet EdenMoment.prices 80 Bundle0010.v0 :=
  witness% EdenMoment.prices 80 Zone10.valid0 Bundle0010.v0
private theorem check80 : test 80 Bundle0010.v0 (EdenMoment.prices 80) pk80.result = true := by decide +kernel
theorem ok80 : Done EdenMoment.prices 80 := ⟨Bundle0010.v0,pk80,check80⟩

private noncomputable def pk81 : Packet EdenMoment.prices 81 Bundle0010.v1 :=
  witness% EdenMoment.prices 81 Zone10.valid1 Bundle0010.v1
private theorem check81 : test 81 Bundle0010.v1 (EdenMoment.prices 81) pk81.result = true := by decide +kernel
theorem ok81 : Done EdenMoment.prices 81 := ⟨Bundle0010.v1,pk81,check81⟩

private noncomputable def pk82 : Packet EdenMoment.prices 82 Bundle0010.v2 :=
  witness% EdenMoment.prices 82 Zone10.valid2 Bundle0010.v2
private theorem check82 : test 82 Bundle0010.v2 (EdenMoment.prices 82) pk82.result = true := by decide +kernel
theorem ok82 : Done EdenMoment.prices 82 := ⟨Bundle0010.v2,pk82,check82⟩

private noncomputable def pk83 : Packet EdenMoment.prices 83 Bundle0010.v3 :=
  witness% EdenMoment.prices 83 Zone10.valid3 Bundle0010.v3
private theorem check83 : test 83 Bundle0010.v3 (EdenMoment.prices 83) pk83.result = true := by decide +kernel
theorem ok83 : Done EdenMoment.prices 83 := ⟨Bundle0010.v3,pk83,check83⟩
theorem ready : Complete prices 80 84 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok80) (EdenMoment.single ok81)) (EdenMoment.merge (EdenMoment.single ok82) (EdenMoment.single ok83)))
end TiltSeg0020
#print axioms TiltSeg0020.ready
