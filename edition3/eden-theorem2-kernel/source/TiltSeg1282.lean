import TiltDB
import TiltImport
import Zone0641
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1282

private noncomputable def pk5128 : Packet EdenMoment.prices 5128 Bundle0641.v0 :=
  witness% EdenMoment.prices 5128 Zone641.valid0 Bundle0641.v0
private theorem check5128 : test 5128 Bundle0641.v0 (EdenMoment.prices 5128) pk5128.result = true := by decide +kernel
theorem ok5128 : Done EdenMoment.prices 5128 := ⟨Bundle0641.v0,pk5128,check5128⟩

private noncomputable def pk5129 : Packet EdenMoment.prices 5129 Bundle0641.v1 :=
  witness% EdenMoment.prices 5129 Zone641.valid1 Bundle0641.v1
private theorem check5129 : test 5129 Bundle0641.v1 (EdenMoment.prices 5129) pk5129.result = true := by decide +kernel
theorem ok5129 : Done EdenMoment.prices 5129 := ⟨Bundle0641.v1,pk5129,check5129⟩

private noncomputable def pk5130 : Packet EdenMoment.prices 5130 Bundle0641.v2 :=
  witness% EdenMoment.prices 5130 Zone641.valid2 Bundle0641.v2
private theorem check5130 : test 5130 Bundle0641.v2 (EdenMoment.prices 5130) pk5130.result = true := by decide +kernel
theorem ok5130 : Done EdenMoment.prices 5130 := ⟨Bundle0641.v2,pk5130,check5130⟩

private noncomputable def pk5131 : Packet EdenMoment.prices 5131 Bundle0641.v3 :=
  witness% EdenMoment.prices 5131 Zone641.valid3 Bundle0641.v3
private theorem check5131 : test 5131 Bundle0641.v3 (EdenMoment.prices 5131) pk5131.result = true := by decide +kernel
theorem ok5131 : Done EdenMoment.prices 5131 := ⟨Bundle0641.v3,pk5131,check5131⟩
theorem ready : Complete prices 5128 5132 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5128) (EdenMoment.single ok5129)) (EdenMoment.merge (EdenMoment.single ok5130) (EdenMoment.single ok5131)))
end TiltSeg1282
#print axioms TiltSeg1282.ready
