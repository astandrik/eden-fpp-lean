import TiltDB
import TiltImport
import Zone0584
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1168

private noncomputable def pk4672 : Packet EdenMoment.prices 4672 Bundle0584.v0 :=
  witness% EdenMoment.prices 4672 Zone584.valid0 Bundle0584.v0
private theorem check4672 : test 4672 Bundle0584.v0 (EdenMoment.prices 4672) pk4672.result = true := by decide +kernel
theorem ok4672 : Done EdenMoment.prices 4672 := ⟨Bundle0584.v0,pk4672,check4672⟩

private noncomputable def pk4673 : Packet EdenMoment.prices 4673 Bundle0584.v1 :=
  witness% EdenMoment.prices 4673 Zone584.valid1 Bundle0584.v1
private theorem check4673 : test 4673 Bundle0584.v1 (EdenMoment.prices 4673) pk4673.result = true := by decide +kernel
theorem ok4673 : Done EdenMoment.prices 4673 := ⟨Bundle0584.v1,pk4673,check4673⟩

private noncomputable def pk4674 : Packet EdenMoment.prices 4674 Bundle0584.v2 :=
  witness% EdenMoment.prices 4674 Zone584.valid2 Bundle0584.v2
private theorem check4674 : test 4674 Bundle0584.v2 (EdenMoment.prices 4674) pk4674.result = true := by decide +kernel
theorem ok4674 : Done EdenMoment.prices 4674 := ⟨Bundle0584.v2,pk4674,check4674⟩

private noncomputable def pk4675 : Packet EdenMoment.prices 4675 Bundle0584.v3 :=
  witness% EdenMoment.prices 4675 Zone584.valid3 Bundle0584.v3
private theorem check4675 : test 4675 Bundle0584.v3 (EdenMoment.prices 4675) pk4675.result = true := by decide +kernel
theorem ok4675 : Done EdenMoment.prices 4675 := ⟨Bundle0584.v3,pk4675,check4675⟩
theorem ready : Complete prices 4672 4676 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4672) (EdenMoment.single ok4673)) (EdenMoment.merge (EdenMoment.single ok4674) (EdenMoment.single ok4675)))
end TiltSeg1168
#print axioms TiltSeg1168.ready
