import TiltDB
import TiltImport
import Zone0573
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1146

private noncomputable def pk4584 : Packet EdenMoment.prices 4584 Bundle0573.v0 :=
  witness% EdenMoment.prices 4584 Zone573.valid0 Bundle0573.v0
private theorem check4584 : test 4584 Bundle0573.v0 (EdenMoment.prices 4584) pk4584.result = true := by decide +kernel
theorem ok4584 : Done EdenMoment.prices 4584 := ⟨Bundle0573.v0,pk4584,check4584⟩

private noncomputable def pk4585 : Packet EdenMoment.prices 4585 Bundle0573.v1 :=
  witness% EdenMoment.prices 4585 Zone573.valid1 Bundle0573.v1
private theorem check4585 : test 4585 Bundle0573.v1 (EdenMoment.prices 4585) pk4585.result = true := by decide +kernel
theorem ok4585 : Done EdenMoment.prices 4585 := ⟨Bundle0573.v1,pk4585,check4585⟩

private noncomputable def pk4586 : Packet EdenMoment.prices 4586 Bundle0573.v2 :=
  witness% EdenMoment.prices 4586 Zone573.valid2 Bundle0573.v2
private theorem check4586 : test 4586 Bundle0573.v2 (EdenMoment.prices 4586) pk4586.result = true := by decide +kernel
theorem ok4586 : Done EdenMoment.prices 4586 := ⟨Bundle0573.v2,pk4586,check4586⟩

private noncomputable def pk4587 : Packet EdenMoment.prices 4587 Bundle0573.v3 :=
  witness% EdenMoment.prices 4587 Zone573.valid3 Bundle0573.v3
private theorem check4587 : test 4587 Bundle0573.v3 (EdenMoment.prices 4587) pk4587.result = true := by decide +kernel
theorem ok4587 : Done EdenMoment.prices 4587 := ⟨Bundle0573.v3,pk4587,check4587⟩
theorem ready : Complete prices 4584 4588 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4584) (EdenMoment.single ok4585)) (EdenMoment.merge (EdenMoment.single ok4586) (EdenMoment.single ok4587)))
end TiltSeg1146
#print axioms TiltSeg1146.ready
