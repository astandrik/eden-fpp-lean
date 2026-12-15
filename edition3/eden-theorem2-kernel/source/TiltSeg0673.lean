import TiltDB
import TiltImport
import Zone0336
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0673

private noncomputable def pk2692 : Packet EdenMoment.prices 2692 Bundle0336.v4 :=
  witness% EdenMoment.prices 2692 Zone336.valid4 Bundle0336.v4
private theorem check2692 : test 2692 Bundle0336.v4 (EdenMoment.prices 2692) pk2692.result = true := by decide +kernel
theorem ok2692 : Done EdenMoment.prices 2692 := ⟨Bundle0336.v4,pk2692,check2692⟩

private noncomputable def pk2693 : Packet EdenMoment.prices 2693 Bundle0336.v5 :=
  witness% EdenMoment.prices 2693 Zone336.valid5 Bundle0336.v5
private theorem check2693 : test 2693 Bundle0336.v5 (EdenMoment.prices 2693) pk2693.result = true := by decide +kernel
theorem ok2693 : Done EdenMoment.prices 2693 := ⟨Bundle0336.v5,pk2693,check2693⟩

private noncomputable def pk2694 : Packet EdenMoment.prices 2694 Bundle0336.v6 :=
  witness% EdenMoment.prices 2694 Zone336.valid6 Bundle0336.v6
private theorem check2694 : test 2694 Bundle0336.v6 (EdenMoment.prices 2694) pk2694.result = true := by decide +kernel
theorem ok2694 : Done EdenMoment.prices 2694 := ⟨Bundle0336.v6,pk2694,check2694⟩

private noncomputable def pk2695 : Packet EdenMoment.prices 2695 Bundle0336.v7 :=
  witness% EdenMoment.prices 2695 Zone336.valid7 Bundle0336.v7
private theorem check2695 : test 2695 Bundle0336.v7 (EdenMoment.prices 2695) pk2695.result = true := by decide +kernel
theorem ok2695 : Done EdenMoment.prices 2695 := ⟨Bundle0336.v7,pk2695,check2695⟩
theorem ready : Complete prices 2692 2696 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2692) (EdenMoment.single ok2693)) (EdenMoment.merge (EdenMoment.single ok2694) (EdenMoment.single ok2695)))
end TiltSeg0673
#print axioms TiltSeg0673.ready
