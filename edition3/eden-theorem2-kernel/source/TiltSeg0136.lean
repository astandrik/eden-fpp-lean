import TiltDB
import TiltImport
import Zone0068
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0136

private noncomputable def pk544 : Packet EdenMoment.prices 544 Bundle0068.v0 :=
  witness% EdenMoment.prices 544 Zone68.valid0 Bundle0068.v0
private theorem check544 : test 544 Bundle0068.v0 (EdenMoment.prices 544) pk544.result = true := by decide +kernel
theorem ok544 : Done EdenMoment.prices 544 := ⟨Bundle0068.v0,pk544,check544⟩

private noncomputable def pk545 : Packet EdenMoment.prices 545 Bundle0068.v1 :=
  witness% EdenMoment.prices 545 Zone68.valid1 Bundle0068.v1
private theorem check545 : test 545 Bundle0068.v1 (EdenMoment.prices 545) pk545.result = true := by decide +kernel
theorem ok545 : Done EdenMoment.prices 545 := ⟨Bundle0068.v1,pk545,check545⟩

private noncomputable def pk546 : Packet EdenMoment.prices 546 Bundle0068.v2 :=
  witness% EdenMoment.prices 546 Zone68.valid2 Bundle0068.v2
private theorem check546 : test 546 Bundle0068.v2 (EdenMoment.prices 546) pk546.result = true := by decide +kernel
theorem ok546 : Done EdenMoment.prices 546 := ⟨Bundle0068.v2,pk546,check546⟩

private noncomputable def pk547 : Packet EdenMoment.prices 547 Bundle0068.v3 :=
  witness% EdenMoment.prices 547 Zone68.valid3 Bundle0068.v3
private theorem check547 : test 547 Bundle0068.v3 (EdenMoment.prices 547) pk547.result = true := by decide +kernel
theorem ok547 : Done EdenMoment.prices 547 := ⟨Bundle0068.v3,pk547,check547⟩
theorem ready : Complete prices 544 548 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok544) (EdenMoment.single ok545)) (EdenMoment.merge (EdenMoment.single ok546) (EdenMoment.single ok547)))
end TiltSeg0136
#print axioms TiltSeg0136.ready
