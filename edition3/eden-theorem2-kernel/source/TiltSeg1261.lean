import TiltDB
import TiltImport
import Zone0630
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1261

private noncomputable def pk5044 : Packet EdenMoment.prices 5044 Bundle0630.v4 :=
  witness% EdenMoment.prices 5044 Zone630.valid4 Bundle0630.v4
private theorem check5044 : test 5044 Bundle0630.v4 (EdenMoment.prices 5044) pk5044.result = true := by decide +kernel
theorem ok5044 : Done EdenMoment.prices 5044 := ⟨Bundle0630.v4,pk5044,check5044⟩

private noncomputable def pk5045 : Packet EdenMoment.prices 5045 Bundle0630.v5 :=
  witness% EdenMoment.prices 5045 Zone630.valid5 Bundle0630.v5
private theorem check5045 : test 5045 Bundle0630.v5 (EdenMoment.prices 5045) pk5045.result = true := by decide +kernel
theorem ok5045 : Done EdenMoment.prices 5045 := ⟨Bundle0630.v5,pk5045,check5045⟩

private noncomputable def pk5046 : Packet EdenMoment.prices 5046 Bundle0630.v6 :=
  witness% EdenMoment.prices 5046 Zone630.valid6 Bundle0630.v6
private theorem check5046 : test 5046 Bundle0630.v6 (EdenMoment.prices 5046) pk5046.result = true := by decide +kernel
theorem ok5046 : Done EdenMoment.prices 5046 := ⟨Bundle0630.v6,pk5046,check5046⟩

private noncomputable def pk5047 : Packet EdenMoment.prices 5047 Bundle0630.v7 :=
  witness% EdenMoment.prices 5047 Zone630.valid7 Bundle0630.v7
private theorem check5047 : test 5047 Bundle0630.v7 (EdenMoment.prices 5047) pk5047.result = true := by decide +kernel
theorem ok5047 : Done EdenMoment.prices 5047 := ⟨Bundle0630.v7,pk5047,check5047⟩
theorem ready : Complete prices 5044 5048 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5044) (EdenMoment.single ok5045)) (EdenMoment.merge (EdenMoment.single ok5046) (EdenMoment.single ok5047)))
end TiltSeg1261
#print axioms TiltSeg1261.ready
