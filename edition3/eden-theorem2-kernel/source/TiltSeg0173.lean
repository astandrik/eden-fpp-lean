import TiltDB
import TiltImport
import Zone0086
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0173

private noncomputable def pk692 : Packet EdenMoment.prices 692 Bundle0086.v4 :=
  witness% EdenMoment.prices 692 Zone86.valid4 Bundle0086.v4
private theorem check692 : test 692 Bundle0086.v4 (EdenMoment.prices 692) pk692.result = true := by decide +kernel
theorem ok692 : Done EdenMoment.prices 692 := ⟨Bundle0086.v4,pk692,check692⟩

private noncomputable def pk693 : Packet EdenMoment.prices 693 Bundle0086.v5 :=
  witness% EdenMoment.prices 693 Zone86.valid5 Bundle0086.v5
private theorem check693 : test 693 Bundle0086.v5 (EdenMoment.prices 693) pk693.result = true := by decide +kernel
theorem ok693 : Done EdenMoment.prices 693 := ⟨Bundle0086.v5,pk693,check693⟩

private noncomputable def pk694 : Packet EdenMoment.prices 694 Bundle0086.v6 :=
  witness% EdenMoment.prices 694 Zone86.valid6 Bundle0086.v6
private theorem check694 : test 694 Bundle0086.v6 (EdenMoment.prices 694) pk694.result = true := by decide +kernel
theorem ok694 : Done EdenMoment.prices 694 := ⟨Bundle0086.v6,pk694,check694⟩

private noncomputable def pk695 : Packet EdenMoment.prices 695 Bundle0086.v7 :=
  witness% EdenMoment.prices 695 Zone86.valid7 Bundle0086.v7
private theorem check695 : test 695 Bundle0086.v7 (EdenMoment.prices 695) pk695.result = true := by decide +kernel
theorem ok695 : Done EdenMoment.prices 695 := ⟨Bundle0086.v7,pk695,check695⟩
theorem ready : Complete prices 692 696 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok692) (EdenMoment.single ok693)) (EdenMoment.merge (EdenMoment.single ok694) (EdenMoment.single ok695)))
end TiltSeg0173
#print axioms TiltSeg0173.ready
