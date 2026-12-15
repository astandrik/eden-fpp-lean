import TiltDB
import TiltImport
import Zone0190
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0380

private noncomputable def pk1520 : Packet EdenMoment.prices 1520 Bundle0190.v0 :=
  witness% EdenMoment.prices 1520 Zone190.valid0 Bundle0190.v0
private theorem check1520 : test 1520 Bundle0190.v0 (EdenMoment.prices 1520) pk1520.result = true := by decide +kernel
theorem ok1520 : Done EdenMoment.prices 1520 := ⟨Bundle0190.v0,pk1520,check1520⟩

private noncomputable def pk1521 : Packet EdenMoment.prices 1521 Bundle0190.v1 :=
  witness% EdenMoment.prices 1521 Zone190.valid1 Bundle0190.v1
private theorem check1521 : test 1521 Bundle0190.v1 (EdenMoment.prices 1521) pk1521.result = true := by decide +kernel
theorem ok1521 : Done EdenMoment.prices 1521 := ⟨Bundle0190.v1,pk1521,check1521⟩

private noncomputable def pk1522 : Packet EdenMoment.prices 1522 Bundle0190.v2 :=
  witness% EdenMoment.prices 1522 Zone190.valid2 Bundle0190.v2
private theorem check1522 : test 1522 Bundle0190.v2 (EdenMoment.prices 1522) pk1522.result = true := by decide +kernel
theorem ok1522 : Done EdenMoment.prices 1522 := ⟨Bundle0190.v2,pk1522,check1522⟩

private noncomputable def pk1523 : Packet EdenMoment.prices 1523 Bundle0190.v3 :=
  witness% EdenMoment.prices 1523 Zone190.valid3 Bundle0190.v3
private theorem check1523 : test 1523 Bundle0190.v3 (EdenMoment.prices 1523) pk1523.result = true := by decide +kernel
theorem ok1523 : Done EdenMoment.prices 1523 := ⟨Bundle0190.v3,pk1523,check1523⟩
theorem ready : Complete prices 1520 1524 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1520) (EdenMoment.single ok1521)) (EdenMoment.merge (EdenMoment.single ok1522) (EdenMoment.single ok1523)))
end TiltSeg0380
#print axioms TiltSeg0380.ready
