import TiltDB
import TiltImport
import Zone0815
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1630

private noncomputable def pk6520 : Packet EdenMoment.prices 6520 Bundle0815.v0 :=
  witness% EdenMoment.prices 6520 Zone815.valid0 Bundle0815.v0
private theorem check6520 : test 6520 Bundle0815.v0 (EdenMoment.prices 6520) pk6520.result = true := by decide +kernel
theorem ok6520 : Done EdenMoment.prices 6520 := ⟨Bundle0815.v0,pk6520,check6520⟩

private noncomputable def pk6521 : Packet EdenMoment.prices 6521 Bundle0815.v1 :=
  witness% EdenMoment.prices 6521 Zone815.valid1 Bundle0815.v1
private theorem check6521 : test 6521 Bundle0815.v1 (EdenMoment.prices 6521) pk6521.result = true := by decide +kernel
theorem ok6521 : Done EdenMoment.prices 6521 := ⟨Bundle0815.v1,pk6521,check6521⟩

private noncomputable def pk6522 : Packet EdenMoment.prices 6522 Bundle0815.v2 :=
  witness% EdenMoment.prices 6522 Zone815.valid2 Bundle0815.v2
private theorem check6522 : test 6522 Bundle0815.v2 (EdenMoment.prices 6522) pk6522.result = true := by decide +kernel
theorem ok6522 : Done EdenMoment.prices 6522 := ⟨Bundle0815.v2,pk6522,check6522⟩

private noncomputable def pk6523 : Packet EdenMoment.prices 6523 Bundle0815.v3 :=
  witness% EdenMoment.prices 6523 Zone815.valid3 Bundle0815.v3
private theorem check6523 : test 6523 Bundle0815.v3 (EdenMoment.prices 6523) pk6523.result = true := by decide +kernel
theorem ok6523 : Done EdenMoment.prices 6523 := ⟨Bundle0815.v3,pk6523,check6523⟩
theorem ready : Complete prices 6520 6524 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6520) (EdenMoment.single ok6521)) (EdenMoment.merge (EdenMoment.single ok6522) (EdenMoment.single ok6523)))
end TiltSeg1630
#print axioms TiltSeg1630.ready
