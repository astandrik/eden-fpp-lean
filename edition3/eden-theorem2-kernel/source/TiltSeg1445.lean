import TiltDB
import TiltImport
import Zone0722
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1445

private noncomputable def pk5780 : Packet EdenMoment.prices 5780 Bundle0722.v4 :=
  witness% EdenMoment.prices 5780 Zone722.valid4 Bundle0722.v4
private theorem check5780 : test 5780 Bundle0722.v4 (EdenMoment.prices 5780) pk5780.result = true := by decide +kernel
theorem ok5780 : Done EdenMoment.prices 5780 := ⟨Bundle0722.v4,pk5780,check5780⟩

private noncomputable def pk5781 : Packet EdenMoment.prices 5781 Bundle0722.v5 :=
  witness% EdenMoment.prices 5781 Zone722.valid5 Bundle0722.v5
private theorem check5781 : test 5781 Bundle0722.v5 (EdenMoment.prices 5781) pk5781.result = true := by decide +kernel
theorem ok5781 : Done EdenMoment.prices 5781 := ⟨Bundle0722.v5,pk5781,check5781⟩

private noncomputable def pk5782 : Packet EdenMoment.prices 5782 Bundle0722.v6 :=
  witness% EdenMoment.prices 5782 Zone722.valid6 Bundle0722.v6
private theorem check5782 : test 5782 Bundle0722.v6 (EdenMoment.prices 5782) pk5782.result = true := by decide +kernel
theorem ok5782 : Done EdenMoment.prices 5782 := ⟨Bundle0722.v6,pk5782,check5782⟩

private noncomputable def pk5783 : Packet EdenMoment.prices 5783 Bundle0722.v7 :=
  witness% EdenMoment.prices 5783 Zone722.valid7 Bundle0722.v7
private theorem check5783 : test 5783 Bundle0722.v7 (EdenMoment.prices 5783) pk5783.result = true := by decide +kernel
theorem ok5783 : Done EdenMoment.prices 5783 := ⟨Bundle0722.v7,pk5783,check5783⟩
theorem ready : Complete prices 5780 5784 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5780) (EdenMoment.single ok5781)) (EdenMoment.merge (EdenMoment.single ok5782) (EdenMoment.single ok5783)))
end TiltSeg1445
#print axioms TiltSeg1445.ready
