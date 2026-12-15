import TiltDB
import TiltImport
import Zone0092
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0184

private noncomputable def pk736 : Packet EdenMoment.prices 736 Bundle0092.v0 :=
  witness% EdenMoment.prices 736 Zone92.valid0 Bundle0092.v0
private theorem check736 : test 736 Bundle0092.v0 (EdenMoment.prices 736) pk736.result = true := by decide +kernel
theorem ok736 : Done EdenMoment.prices 736 := ⟨Bundle0092.v0,pk736,check736⟩

private noncomputable def pk737 : Packet EdenMoment.prices 737 Bundle0092.v1 :=
  witness% EdenMoment.prices 737 Zone92.valid1 Bundle0092.v1
private theorem check737 : test 737 Bundle0092.v1 (EdenMoment.prices 737) pk737.result = true := by decide +kernel
theorem ok737 : Done EdenMoment.prices 737 := ⟨Bundle0092.v1,pk737,check737⟩

private noncomputable def pk738 : Packet EdenMoment.prices 738 Bundle0092.v2 :=
  witness% EdenMoment.prices 738 Zone92.valid2 Bundle0092.v2
private theorem check738 : test 738 Bundle0092.v2 (EdenMoment.prices 738) pk738.result = true := by decide +kernel
theorem ok738 : Done EdenMoment.prices 738 := ⟨Bundle0092.v2,pk738,check738⟩

private noncomputable def pk739 : Packet EdenMoment.prices 739 Bundle0092.v3 :=
  witness% EdenMoment.prices 739 Zone92.valid3 Bundle0092.v3
private theorem check739 : test 739 Bundle0092.v3 (EdenMoment.prices 739) pk739.result = true := by decide +kernel
theorem ok739 : Done EdenMoment.prices 739 := ⟨Bundle0092.v3,pk739,check739⟩
theorem ready : Complete prices 736 740 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok736) (EdenMoment.single ok737)) (EdenMoment.merge (EdenMoment.single ok738) (EdenMoment.single ok739)))
end TiltSeg0184
#print axioms TiltSeg0184.ready
