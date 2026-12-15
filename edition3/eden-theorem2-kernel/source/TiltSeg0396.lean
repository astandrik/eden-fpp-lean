import TiltDB
import TiltImport
import Zone0198
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0396

private noncomputable def pk1584 : Packet EdenMoment.prices 1584 Bundle0198.v0 :=
  witness% EdenMoment.prices 1584 Zone198.valid0 Bundle0198.v0
private theorem check1584 : test 1584 Bundle0198.v0 (EdenMoment.prices 1584) pk1584.result = true := by decide +kernel
theorem ok1584 : Done EdenMoment.prices 1584 := ⟨Bundle0198.v0,pk1584,check1584⟩

private noncomputable def pk1585 : Packet EdenMoment.prices 1585 Bundle0198.v1 :=
  witness% EdenMoment.prices 1585 Zone198.valid1 Bundle0198.v1
private theorem check1585 : test 1585 Bundle0198.v1 (EdenMoment.prices 1585) pk1585.result = true := by decide +kernel
theorem ok1585 : Done EdenMoment.prices 1585 := ⟨Bundle0198.v1,pk1585,check1585⟩

private noncomputable def pk1586 : Packet EdenMoment.prices 1586 Bundle0198.v2 :=
  witness% EdenMoment.prices 1586 Zone198.valid2 Bundle0198.v2
private theorem check1586 : test 1586 Bundle0198.v2 (EdenMoment.prices 1586) pk1586.result = true := by decide +kernel
theorem ok1586 : Done EdenMoment.prices 1586 := ⟨Bundle0198.v2,pk1586,check1586⟩

private noncomputable def pk1587 : Packet EdenMoment.prices 1587 Bundle0198.v3 :=
  witness% EdenMoment.prices 1587 Zone198.valid3 Bundle0198.v3
private theorem check1587 : test 1587 Bundle0198.v3 (EdenMoment.prices 1587) pk1587.result = true := by decide +kernel
theorem ok1587 : Done EdenMoment.prices 1587 := ⟨Bundle0198.v3,pk1587,check1587⟩
theorem ready : Complete prices 1584 1588 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1584) (EdenMoment.single ok1585)) (EdenMoment.merge (EdenMoment.single ok1586) (EdenMoment.single ok1587)))
end TiltSeg0396
#print axioms TiltSeg0396.ready
