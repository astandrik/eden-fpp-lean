import TiltDB
import TiltImport
import Zone0198
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0397

private noncomputable def pk1588 : Packet EdenMoment.prices 1588 Bundle0198.v4 :=
  witness% EdenMoment.prices 1588 Zone198.valid4 Bundle0198.v4
private theorem check1588 : test 1588 Bundle0198.v4 (EdenMoment.prices 1588) pk1588.result = true := by decide +kernel
theorem ok1588 : Done EdenMoment.prices 1588 := ⟨Bundle0198.v4,pk1588,check1588⟩

private noncomputable def pk1589 : Packet EdenMoment.prices 1589 Bundle0198.v5 :=
  witness% EdenMoment.prices 1589 Zone198.valid5 Bundle0198.v5
private theorem check1589 : test 1589 Bundle0198.v5 (EdenMoment.prices 1589) pk1589.result = true := by decide +kernel
theorem ok1589 : Done EdenMoment.prices 1589 := ⟨Bundle0198.v5,pk1589,check1589⟩

private noncomputable def pk1590 : Packet EdenMoment.prices 1590 Bundle0198.v6 :=
  witness% EdenMoment.prices 1590 Zone198.valid6 Bundle0198.v6
private theorem check1590 : test 1590 Bundle0198.v6 (EdenMoment.prices 1590) pk1590.result = true := by decide +kernel
theorem ok1590 : Done EdenMoment.prices 1590 := ⟨Bundle0198.v6,pk1590,check1590⟩

private noncomputable def pk1591 : Packet EdenMoment.prices 1591 Bundle0198.v7 :=
  witness% EdenMoment.prices 1591 Zone198.valid7 Bundle0198.v7
private theorem check1591 : test 1591 Bundle0198.v7 (EdenMoment.prices 1591) pk1591.result = true := by decide +kernel
theorem ok1591 : Done EdenMoment.prices 1591 := ⟨Bundle0198.v7,pk1591,check1591⟩
theorem ready : Complete prices 1588 1592 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1588) (EdenMoment.single ok1589)) (EdenMoment.merge (EdenMoment.single ok1590) (EdenMoment.single ok1591)))
end TiltSeg0397
#print axioms TiltSeg0397.ready
