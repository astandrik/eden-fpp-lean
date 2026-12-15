import TiltDB
import TiltImport
import Zone0698
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1397

private noncomputable def pk5588 : Packet EdenMoment.prices 5588 Bundle0698.v4 :=
  witness% EdenMoment.prices 5588 Zone698.valid4 Bundle0698.v4
private theorem check5588 : test 5588 Bundle0698.v4 (EdenMoment.prices 5588) pk5588.result = true := by decide +kernel
theorem ok5588 : Done EdenMoment.prices 5588 := ⟨Bundle0698.v4,pk5588,check5588⟩

private noncomputable def pk5589 : Packet EdenMoment.prices 5589 Bundle0698.v5 :=
  witness% EdenMoment.prices 5589 Zone698.valid5 Bundle0698.v5
private theorem check5589 : test 5589 Bundle0698.v5 (EdenMoment.prices 5589) pk5589.result = true := by decide +kernel
theorem ok5589 : Done EdenMoment.prices 5589 := ⟨Bundle0698.v5,pk5589,check5589⟩

private noncomputable def pk5590 : Packet EdenMoment.prices 5590 Bundle0698.v6 :=
  witness% EdenMoment.prices 5590 Zone698.valid6 Bundle0698.v6
private theorem check5590 : test 5590 Bundle0698.v6 (EdenMoment.prices 5590) pk5590.result = true := by decide +kernel
theorem ok5590 : Done EdenMoment.prices 5590 := ⟨Bundle0698.v6,pk5590,check5590⟩

private noncomputable def pk5591 : Packet EdenMoment.prices 5591 Bundle0698.v7 :=
  witness% EdenMoment.prices 5591 Zone698.valid7 Bundle0698.v7
private theorem check5591 : test 5591 Bundle0698.v7 (EdenMoment.prices 5591) pk5591.result = true := by decide +kernel
theorem ok5591 : Done EdenMoment.prices 5591 := ⟨Bundle0698.v7,pk5591,check5591⟩
theorem ready : Complete prices 5588 5592 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5588) (EdenMoment.single ok5589)) (EdenMoment.merge (EdenMoment.single ok5590) (EdenMoment.single ok5591)))
end TiltSeg1397
#print axioms TiltSeg1397.ready
