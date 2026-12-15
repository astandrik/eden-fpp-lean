import TiltDB
import TiltImport
import Zone0584
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1169

private noncomputable def pk4676 : Packet EdenMoment.prices 4676 Bundle0584.v4 :=
  witness% EdenMoment.prices 4676 Zone584.valid4 Bundle0584.v4
private theorem check4676 : test 4676 Bundle0584.v4 (EdenMoment.prices 4676) pk4676.result = true := by decide +kernel
theorem ok4676 : Done EdenMoment.prices 4676 := ⟨Bundle0584.v4,pk4676,check4676⟩

private noncomputable def pk4677 : Packet EdenMoment.prices 4677 Bundle0584.v5 :=
  witness% EdenMoment.prices 4677 Zone584.valid5 Bundle0584.v5
private theorem check4677 : test 4677 Bundle0584.v5 (EdenMoment.prices 4677) pk4677.result = true := by decide +kernel
theorem ok4677 : Done EdenMoment.prices 4677 := ⟨Bundle0584.v5,pk4677,check4677⟩

private noncomputable def pk4678 : Packet EdenMoment.prices 4678 Bundle0584.v6 :=
  witness% EdenMoment.prices 4678 Zone584.valid6 Bundle0584.v6
private theorem check4678 : test 4678 Bundle0584.v6 (EdenMoment.prices 4678) pk4678.result = true := by decide +kernel
theorem ok4678 : Done EdenMoment.prices 4678 := ⟨Bundle0584.v6,pk4678,check4678⟩

private noncomputable def pk4679 : Packet EdenMoment.prices 4679 Bundle0584.v7 :=
  witness% EdenMoment.prices 4679 Zone584.valid7 Bundle0584.v7
private theorem check4679 : test 4679 Bundle0584.v7 (EdenMoment.prices 4679) pk4679.result = true := by decide +kernel
theorem ok4679 : Done EdenMoment.prices 4679 := ⟨Bundle0584.v7,pk4679,check4679⟩
theorem ready : Complete prices 4676 4680 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4676) (EdenMoment.single ok4677)) (EdenMoment.merge (EdenMoment.single ok4678) (EdenMoment.single ok4679)))
end TiltSeg1169
#print axioms TiltSeg1169.ready
