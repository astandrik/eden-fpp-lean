import TiltDB
import TiltImport
import Zone0077
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0155

private noncomputable def pk620 : Packet EdenMoment.prices 620 Bundle0077.v4 :=
  witness% EdenMoment.prices 620 Zone77.valid4 Bundle0077.v4
private theorem check620 : test 620 Bundle0077.v4 (EdenMoment.prices 620) pk620.result = true := by decide +kernel
theorem ok620 : Done EdenMoment.prices 620 := ⟨Bundle0077.v4,pk620,check620⟩

private noncomputable def pk621 : Packet EdenMoment.prices 621 Bundle0077.v5 :=
  witness% EdenMoment.prices 621 Zone77.valid5 Bundle0077.v5
private theorem check621 : test 621 Bundle0077.v5 (EdenMoment.prices 621) pk621.result = true := by decide +kernel
theorem ok621 : Done EdenMoment.prices 621 := ⟨Bundle0077.v5,pk621,check621⟩

private noncomputable def pk622 : Packet EdenMoment.prices 622 Bundle0077.v6 :=
  witness% EdenMoment.prices 622 Zone77.valid6 Bundle0077.v6
private theorem check622 : test 622 Bundle0077.v6 (EdenMoment.prices 622) pk622.result = true := by decide +kernel
theorem ok622 : Done EdenMoment.prices 622 := ⟨Bundle0077.v6,pk622,check622⟩

private noncomputable def pk623 : Packet EdenMoment.prices 623 Bundle0077.v7 :=
  witness% EdenMoment.prices 623 Zone77.valid7 Bundle0077.v7
private theorem check623 : test 623 Bundle0077.v7 (EdenMoment.prices 623) pk623.result = true := by decide +kernel
theorem ok623 : Done EdenMoment.prices 623 := ⟨Bundle0077.v7,pk623,check623⟩
theorem ready : Complete prices 620 624 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok620) (EdenMoment.single ok621)) (EdenMoment.merge (EdenMoment.single ok622) (EdenMoment.single ok623)))
end TiltSeg0155
#print axioms TiltSeg0155.ready
