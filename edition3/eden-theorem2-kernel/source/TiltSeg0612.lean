import TiltDB
import TiltImport
import Zone0306
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0612

private noncomputable def pk2448 : Packet EdenMoment.prices 2448 Bundle0306.v0 :=
  witness% EdenMoment.prices 2448 Zone306.valid0 Bundle0306.v0
private theorem check2448 : test 2448 Bundle0306.v0 (EdenMoment.prices 2448) pk2448.result = true := by decide +kernel
theorem ok2448 : Done EdenMoment.prices 2448 := ⟨Bundle0306.v0,pk2448,check2448⟩

private noncomputable def pk2449 : Packet EdenMoment.prices 2449 Bundle0306.v1 :=
  witness% EdenMoment.prices 2449 Zone306.valid1 Bundle0306.v1
private theorem check2449 : test 2449 Bundle0306.v1 (EdenMoment.prices 2449) pk2449.result = true := by decide +kernel
theorem ok2449 : Done EdenMoment.prices 2449 := ⟨Bundle0306.v1,pk2449,check2449⟩

private noncomputable def pk2450 : Packet EdenMoment.prices 2450 Bundle0306.v2 :=
  witness% EdenMoment.prices 2450 Zone306.valid2 Bundle0306.v2
private theorem check2450 : test 2450 Bundle0306.v2 (EdenMoment.prices 2450) pk2450.result = true := by decide +kernel
theorem ok2450 : Done EdenMoment.prices 2450 := ⟨Bundle0306.v2,pk2450,check2450⟩

private noncomputable def pk2451 : Packet EdenMoment.prices 2451 Bundle0306.v3 :=
  witness% EdenMoment.prices 2451 Zone306.valid3 Bundle0306.v3
private theorem check2451 : test 2451 Bundle0306.v3 (EdenMoment.prices 2451) pk2451.result = true := by decide +kernel
theorem ok2451 : Done EdenMoment.prices 2451 := ⟨Bundle0306.v3,pk2451,check2451⟩
theorem ready : Complete prices 2448 2452 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2448) (EdenMoment.single ok2449)) (EdenMoment.merge (EdenMoment.single ok2450) (EdenMoment.single ok2451)))
end TiltSeg0612
#print axioms TiltSeg0612.ready
