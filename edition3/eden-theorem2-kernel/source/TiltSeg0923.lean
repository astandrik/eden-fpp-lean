import TiltDB
import TiltImport
import Zone0461
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0923

private noncomputable def pk3692 : Packet EdenMoment.prices 3692 Bundle0461.v4 :=
  witness% EdenMoment.prices 3692 Zone461.valid4 Bundle0461.v4
private theorem check3692 : test 3692 Bundle0461.v4 (EdenMoment.prices 3692) pk3692.result = true := by decide +kernel
theorem ok3692 : Done EdenMoment.prices 3692 := ⟨Bundle0461.v4,pk3692,check3692⟩

private noncomputable def pk3693 : Packet EdenMoment.prices 3693 Bundle0461.v5 :=
  witness% EdenMoment.prices 3693 Zone461.valid5 Bundle0461.v5
private theorem check3693 : test 3693 Bundle0461.v5 (EdenMoment.prices 3693) pk3693.result = true := by decide +kernel
theorem ok3693 : Done EdenMoment.prices 3693 := ⟨Bundle0461.v5,pk3693,check3693⟩

private noncomputable def pk3694 : Packet EdenMoment.prices 3694 Bundle0461.v6 :=
  witness% EdenMoment.prices 3694 Zone461.valid6 Bundle0461.v6
private theorem check3694 : test 3694 Bundle0461.v6 (EdenMoment.prices 3694) pk3694.result = true := by decide +kernel
theorem ok3694 : Done EdenMoment.prices 3694 := ⟨Bundle0461.v6,pk3694,check3694⟩

private noncomputable def pk3695 : Packet EdenMoment.prices 3695 Bundle0461.v7 :=
  witness% EdenMoment.prices 3695 Zone461.valid7 Bundle0461.v7
private theorem check3695 : test 3695 Bundle0461.v7 (EdenMoment.prices 3695) pk3695.result = true := by decide +kernel
theorem ok3695 : Done EdenMoment.prices 3695 := ⟨Bundle0461.v7,pk3695,check3695⟩
theorem ready : Complete prices 3692 3696 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3692) (EdenMoment.single ok3693)) (EdenMoment.merge (EdenMoment.single ok3694) (EdenMoment.single ok3695)))
end TiltSeg0923
#print axioms TiltSeg0923.ready
