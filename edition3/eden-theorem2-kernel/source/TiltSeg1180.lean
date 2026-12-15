import TiltDB
import TiltImport
import Zone0590
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1180

private noncomputable def pk4720 : Packet EdenMoment.prices 4720 Bundle0590.v0 :=
  witness% EdenMoment.prices 4720 Zone590.valid0 Bundle0590.v0
private theorem check4720 : test 4720 Bundle0590.v0 (EdenMoment.prices 4720) pk4720.result = true := by decide +kernel
theorem ok4720 : Done EdenMoment.prices 4720 := ⟨Bundle0590.v0,pk4720,check4720⟩

private noncomputable def pk4721 : Packet EdenMoment.prices 4721 Bundle0590.v1 :=
  witness% EdenMoment.prices 4721 Zone590.valid1 Bundle0590.v1
private theorem check4721 : test 4721 Bundle0590.v1 (EdenMoment.prices 4721) pk4721.result = true := by decide +kernel
theorem ok4721 : Done EdenMoment.prices 4721 := ⟨Bundle0590.v1,pk4721,check4721⟩

private noncomputable def pk4722 : Packet EdenMoment.prices 4722 Bundle0590.v2 :=
  witness% EdenMoment.prices 4722 Zone590.valid2 Bundle0590.v2
private theorem check4722 : test 4722 Bundle0590.v2 (EdenMoment.prices 4722) pk4722.result = true := by decide +kernel
theorem ok4722 : Done EdenMoment.prices 4722 := ⟨Bundle0590.v2,pk4722,check4722⟩

private noncomputable def pk4723 : Packet EdenMoment.prices 4723 Bundle0590.v3 :=
  witness% EdenMoment.prices 4723 Zone590.valid3 Bundle0590.v3
private theorem check4723 : test 4723 Bundle0590.v3 (EdenMoment.prices 4723) pk4723.result = true := by decide +kernel
theorem ok4723 : Done EdenMoment.prices 4723 := ⟨Bundle0590.v3,pk4723,check4723⟩
theorem ready : Complete prices 4720 4724 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4720) (EdenMoment.single ok4721)) (EdenMoment.merge (EdenMoment.single ok4722) (EdenMoment.single ok4723)))
end TiltSeg1180
#print axioms TiltSeg1180.ready
