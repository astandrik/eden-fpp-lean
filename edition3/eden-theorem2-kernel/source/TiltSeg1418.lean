import TiltDB
import TiltImport
import Zone0709
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1418

private noncomputable def pk5672 : Packet EdenMoment.prices 5672 Bundle0709.v0 :=
  witness% EdenMoment.prices 5672 Zone709.valid0 Bundle0709.v0
private theorem check5672 : test 5672 Bundle0709.v0 (EdenMoment.prices 5672) pk5672.result = true := by decide +kernel
theorem ok5672 : Done EdenMoment.prices 5672 := ⟨Bundle0709.v0,pk5672,check5672⟩

private noncomputable def pk5673 : Packet EdenMoment.prices 5673 Bundle0709.v1 :=
  witness% EdenMoment.prices 5673 Zone709.valid1 Bundle0709.v1
private theorem check5673 : test 5673 Bundle0709.v1 (EdenMoment.prices 5673) pk5673.result = true := by decide +kernel
theorem ok5673 : Done EdenMoment.prices 5673 := ⟨Bundle0709.v1,pk5673,check5673⟩

private noncomputable def pk5674 : Packet EdenMoment.prices 5674 Bundle0709.v2 :=
  witness% EdenMoment.prices 5674 Zone709.valid2 Bundle0709.v2
private theorem check5674 : test 5674 Bundle0709.v2 (EdenMoment.prices 5674) pk5674.result = true := by decide +kernel
theorem ok5674 : Done EdenMoment.prices 5674 := ⟨Bundle0709.v2,pk5674,check5674⟩

private noncomputable def pk5675 : Packet EdenMoment.prices 5675 Bundle0709.v3 :=
  witness% EdenMoment.prices 5675 Zone709.valid3 Bundle0709.v3
private theorem check5675 : test 5675 Bundle0709.v3 (EdenMoment.prices 5675) pk5675.result = true := by decide +kernel
theorem ok5675 : Done EdenMoment.prices 5675 := ⟨Bundle0709.v3,pk5675,check5675⟩
theorem ready : Complete prices 5672 5676 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5672) (EdenMoment.single ok5673)) (EdenMoment.merge (EdenMoment.single ok5674) (EdenMoment.single ok5675)))
end TiltSeg1418
#print axioms TiltSeg1418.ready
