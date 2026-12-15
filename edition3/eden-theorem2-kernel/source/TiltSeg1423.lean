import TiltDB
import TiltImport
import Zone0711
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1423

private noncomputable def pk5692 : Packet EdenMoment.prices 5692 Bundle0711.v4 :=
  witness% EdenMoment.prices 5692 Zone711.valid4 Bundle0711.v4
private theorem check5692 : test 5692 Bundle0711.v4 (EdenMoment.prices 5692) pk5692.result = true := by decide +kernel
theorem ok5692 : Done EdenMoment.prices 5692 := ⟨Bundle0711.v4,pk5692,check5692⟩

private noncomputable def pk5693 : Packet EdenMoment.prices 5693 Bundle0711.v5 :=
  witness% EdenMoment.prices 5693 Zone711.valid5 Bundle0711.v5
private theorem check5693 : test 5693 Bundle0711.v5 (EdenMoment.prices 5693) pk5693.result = true := by decide +kernel
theorem ok5693 : Done EdenMoment.prices 5693 := ⟨Bundle0711.v5,pk5693,check5693⟩

private noncomputable def pk5694 : Packet EdenMoment.prices 5694 Bundle0711.v6 :=
  witness% EdenMoment.prices 5694 Zone711.valid6 Bundle0711.v6
private theorem check5694 : test 5694 Bundle0711.v6 (EdenMoment.prices 5694) pk5694.result = true := by decide +kernel
theorem ok5694 : Done EdenMoment.prices 5694 := ⟨Bundle0711.v6,pk5694,check5694⟩

private noncomputable def pk5695 : Packet EdenMoment.prices 5695 Bundle0711.v7 :=
  witness% EdenMoment.prices 5695 Zone711.valid7 Bundle0711.v7
private theorem check5695 : test 5695 Bundle0711.v7 (EdenMoment.prices 5695) pk5695.result = true := by decide +kernel
theorem ok5695 : Done EdenMoment.prices 5695 := ⟨Bundle0711.v7,pk5695,check5695⟩
theorem ready : Complete prices 5692 5696 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5692) (EdenMoment.single ok5693)) (EdenMoment.merge (EdenMoment.single ok5694) (EdenMoment.single ok5695)))
end TiltSeg1423
#print axioms TiltSeg1423.ready
