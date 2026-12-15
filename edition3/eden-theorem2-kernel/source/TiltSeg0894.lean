import TiltDB
import TiltImport
import Zone0447
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0894

private noncomputable def pk3576 : Packet EdenMoment.prices 3576 Bundle0447.v0 :=
  witness% EdenMoment.prices 3576 Zone447.valid0 Bundle0447.v0
private theorem check3576 : test 3576 Bundle0447.v0 (EdenMoment.prices 3576) pk3576.result = true := by decide +kernel
theorem ok3576 : Done EdenMoment.prices 3576 := ⟨Bundle0447.v0,pk3576,check3576⟩

private noncomputable def pk3577 : Packet EdenMoment.prices 3577 Bundle0447.v1 :=
  witness% EdenMoment.prices 3577 Zone447.valid1 Bundle0447.v1
private theorem check3577 : test 3577 Bundle0447.v1 (EdenMoment.prices 3577) pk3577.result = true := by decide +kernel
theorem ok3577 : Done EdenMoment.prices 3577 := ⟨Bundle0447.v1,pk3577,check3577⟩

private noncomputable def pk3578 : Packet EdenMoment.prices 3578 Bundle0447.v2 :=
  witness% EdenMoment.prices 3578 Zone447.valid2 Bundle0447.v2
private theorem check3578 : test 3578 Bundle0447.v2 (EdenMoment.prices 3578) pk3578.result = true := by decide +kernel
theorem ok3578 : Done EdenMoment.prices 3578 := ⟨Bundle0447.v2,pk3578,check3578⟩

private noncomputable def pk3579 : Packet EdenMoment.prices 3579 Bundle0447.v3 :=
  witness% EdenMoment.prices 3579 Zone447.valid3 Bundle0447.v3
private theorem check3579 : test 3579 Bundle0447.v3 (EdenMoment.prices 3579) pk3579.result = true := by decide +kernel
theorem ok3579 : Done EdenMoment.prices 3579 := ⟨Bundle0447.v3,pk3579,check3579⟩
theorem ready : Complete prices 3576 3580 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3576) (EdenMoment.single ok3577)) (EdenMoment.merge (EdenMoment.single ok3578) (EdenMoment.single ok3579)))
end TiltSeg0894
#print axioms TiltSeg0894.ready
