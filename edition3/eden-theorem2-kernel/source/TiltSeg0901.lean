import TiltDB
import TiltImport
import Zone0450
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0901

private noncomputable def pk3604 : Packet EdenMoment.prices 3604 Bundle0450.v4 :=
  witness% EdenMoment.prices 3604 Zone450.valid4 Bundle0450.v4
private theorem check3604 : test 3604 Bundle0450.v4 (EdenMoment.prices 3604) pk3604.result = true := by decide +kernel
theorem ok3604 : Done EdenMoment.prices 3604 := ⟨Bundle0450.v4,pk3604,check3604⟩

private noncomputable def pk3605 : Packet EdenMoment.prices 3605 Bundle0450.v5 :=
  witness% EdenMoment.prices 3605 Zone450.valid5 Bundle0450.v5
private theorem check3605 : test 3605 Bundle0450.v5 (EdenMoment.prices 3605) pk3605.result = true := by decide +kernel
theorem ok3605 : Done EdenMoment.prices 3605 := ⟨Bundle0450.v5,pk3605,check3605⟩

private noncomputable def pk3606 : Packet EdenMoment.prices 3606 Bundle0450.v6 :=
  witness% EdenMoment.prices 3606 Zone450.valid6 Bundle0450.v6
private theorem check3606 : test 3606 Bundle0450.v6 (EdenMoment.prices 3606) pk3606.result = true := by decide +kernel
theorem ok3606 : Done EdenMoment.prices 3606 := ⟨Bundle0450.v6,pk3606,check3606⟩

private noncomputable def pk3607 : Packet EdenMoment.prices 3607 Bundle0450.v7 :=
  witness% EdenMoment.prices 3607 Zone450.valid7 Bundle0450.v7
private theorem check3607 : test 3607 Bundle0450.v7 (EdenMoment.prices 3607) pk3607.result = true := by decide +kernel
theorem ok3607 : Done EdenMoment.prices 3607 := ⟨Bundle0450.v7,pk3607,check3607⟩
theorem ready : Complete prices 3604 3608 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3604) (EdenMoment.single ok3605)) (EdenMoment.merge (EdenMoment.single ok3606) (EdenMoment.single ok3607)))
end TiltSeg0901
#print axioms TiltSeg0901.ready
