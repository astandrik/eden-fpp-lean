import TiltDB
import TiltImport
import Zone0195
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0390

private noncomputable def pk1560 : Packet EdenMoment.prices 1560 Bundle0195.v0 :=
  witness% EdenMoment.prices 1560 Zone195.valid0 Bundle0195.v0
private theorem check1560 : test 1560 Bundle0195.v0 (EdenMoment.prices 1560) pk1560.result = true := by decide +kernel
theorem ok1560 : Done EdenMoment.prices 1560 := ⟨Bundle0195.v0,pk1560,check1560⟩

private noncomputable def pk1561 : Packet EdenMoment.prices 1561 Bundle0195.v1 :=
  witness% EdenMoment.prices 1561 Zone195.valid1 Bundle0195.v1
private theorem check1561 : test 1561 Bundle0195.v1 (EdenMoment.prices 1561) pk1561.result = true := by decide +kernel
theorem ok1561 : Done EdenMoment.prices 1561 := ⟨Bundle0195.v1,pk1561,check1561⟩

private noncomputable def pk1562 : Packet EdenMoment.prices 1562 Bundle0195.v2 :=
  witness% EdenMoment.prices 1562 Zone195.valid2 Bundle0195.v2
private theorem check1562 : test 1562 Bundle0195.v2 (EdenMoment.prices 1562) pk1562.result = true := by decide +kernel
theorem ok1562 : Done EdenMoment.prices 1562 := ⟨Bundle0195.v2,pk1562,check1562⟩

private noncomputable def pk1563 : Packet EdenMoment.prices 1563 Bundle0195.v3 :=
  witness% EdenMoment.prices 1563 Zone195.valid3 Bundle0195.v3
private theorem check1563 : test 1563 Bundle0195.v3 (EdenMoment.prices 1563) pk1563.result = true := by decide +kernel
theorem ok1563 : Done EdenMoment.prices 1563 := ⟨Bundle0195.v3,pk1563,check1563⟩
theorem ready : Complete prices 1560 1564 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1560) (EdenMoment.single ok1561)) (EdenMoment.merge (EdenMoment.single ok1562) (EdenMoment.single ok1563)))
end TiltSeg0390
#print axioms TiltSeg0390.ready
