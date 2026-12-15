import TiltDB
import TiltImport
import Zone0455
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0911

private noncomputable def pk3644 : Packet EdenMoment.prices 3644 Bundle0455.v4 :=
  witness% EdenMoment.prices 3644 Zone455.valid4 Bundle0455.v4
private theorem check3644 : test 3644 Bundle0455.v4 (EdenMoment.prices 3644) pk3644.result = true := by decide +kernel
theorem ok3644 : Done EdenMoment.prices 3644 := ⟨Bundle0455.v4,pk3644,check3644⟩

private noncomputable def pk3645 : Packet EdenMoment.prices 3645 Bundle0455.v5 :=
  witness% EdenMoment.prices 3645 Zone455.valid5 Bundle0455.v5
private theorem check3645 : test 3645 Bundle0455.v5 (EdenMoment.prices 3645) pk3645.result = true := by decide +kernel
theorem ok3645 : Done EdenMoment.prices 3645 := ⟨Bundle0455.v5,pk3645,check3645⟩

private noncomputable def pk3646 : Packet EdenMoment.prices 3646 Bundle0455.v6 :=
  witness% EdenMoment.prices 3646 Zone455.valid6 Bundle0455.v6
private theorem check3646 : test 3646 Bundle0455.v6 (EdenMoment.prices 3646) pk3646.result = true := by decide +kernel
theorem ok3646 : Done EdenMoment.prices 3646 := ⟨Bundle0455.v6,pk3646,check3646⟩

private noncomputable def pk3647 : Packet EdenMoment.prices 3647 Bundle0455.v7 :=
  witness% EdenMoment.prices 3647 Zone455.valid7 Bundle0455.v7
private theorem check3647 : test 3647 Bundle0455.v7 (EdenMoment.prices 3647) pk3647.result = true := by decide +kernel
theorem ok3647 : Done EdenMoment.prices 3647 := ⟨Bundle0455.v7,pk3647,check3647⟩
theorem ready : Complete prices 3644 3648 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3644) (EdenMoment.single ok3645)) (EdenMoment.merge (EdenMoment.single ok3646) (EdenMoment.single ok3647)))
end TiltSeg0911
#print axioms TiltSeg0911.ready
