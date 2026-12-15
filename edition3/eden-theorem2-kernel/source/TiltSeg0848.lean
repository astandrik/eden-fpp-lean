import TiltDB
import TiltImport
import Zone0424
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0848

private noncomputable def pk3392 : Packet EdenMoment.prices 3392 Bundle0424.v0 :=
  witness% EdenMoment.prices 3392 Zone424.valid0 Bundle0424.v0
private theorem check3392 : test 3392 Bundle0424.v0 (EdenMoment.prices 3392) pk3392.result = true := by decide +kernel
theorem ok3392 : Done EdenMoment.prices 3392 := ⟨Bundle0424.v0,pk3392,check3392⟩

private noncomputable def pk3393 : Packet EdenMoment.prices 3393 Bundle0424.v1 :=
  witness% EdenMoment.prices 3393 Zone424.valid1 Bundle0424.v1
private theorem check3393 : test 3393 Bundle0424.v1 (EdenMoment.prices 3393) pk3393.result = true := by decide +kernel
theorem ok3393 : Done EdenMoment.prices 3393 := ⟨Bundle0424.v1,pk3393,check3393⟩

private noncomputable def pk3394 : Packet EdenMoment.prices 3394 Bundle0424.v2 :=
  witness% EdenMoment.prices 3394 Zone424.valid2 Bundle0424.v2
private theorem check3394 : test 3394 Bundle0424.v2 (EdenMoment.prices 3394) pk3394.result = true := by decide +kernel
theorem ok3394 : Done EdenMoment.prices 3394 := ⟨Bundle0424.v2,pk3394,check3394⟩

private noncomputable def pk3395 : Packet EdenMoment.prices 3395 Bundle0424.v3 :=
  witness% EdenMoment.prices 3395 Zone424.valid3 Bundle0424.v3
private theorem check3395 : test 3395 Bundle0424.v3 (EdenMoment.prices 3395) pk3395.result = true := by decide +kernel
theorem ok3395 : Done EdenMoment.prices 3395 := ⟨Bundle0424.v3,pk3395,check3395⟩
theorem ready : Complete prices 3392 3396 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3392) (EdenMoment.single ok3393)) (EdenMoment.merge (EdenMoment.single ok3394) (EdenMoment.single ok3395)))
end TiltSeg0848
#print axioms TiltSeg0848.ready
