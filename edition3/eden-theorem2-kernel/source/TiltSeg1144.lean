import TiltDB
import TiltImport
import Zone0572
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1144

private noncomputable def pk4576 : Packet EdenMoment.prices 4576 Bundle0572.v0 :=
  witness% EdenMoment.prices 4576 Zone572.valid0 Bundle0572.v0
private theorem check4576 : test 4576 Bundle0572.v0 (EdenMoment.prices 4576) pk4576.result = true := by decide +kernel
theorem ok4576 : Done EdenMoment.prices 4576 := ⟨Bundle0572.v0,pk4576,check4576⟩

private noncomputable def pk4577 : Packet EdenMoment.prices 4577 Bundle0572.v1 :=
  witness% EdenMoment.prices 4577 Zone572.valid1 Bundle0572.v1
private theorem check4577 : test 4577 Bundle0572.v1 (EdenMoment.prices 4577) pk4577.result = true := by decide +kernel
theorem ok4577 : Done EdenMoment.prices 4577 := ⟨Bundle0572.v1,pk4577,check4577⟩

private noncomputable def pk4578 : Packet EdenMoment.prices 4578 Bundle0572.v2 :=
  witness% EdenMoment.prices 4578 Zone572.valid2 Bundle0572.v2
private theorem check4578 : test 4578 Bundle0572.v2 (EdenMoment.prices 4578) pk4578.result = true := by decide +kernel
theorem ok4578 : Done EdenMoment.prices 4578 := ⟨Bundle0572.v2,pk4578,check4578⟩

private noncomputable def pk4579 : Packet EdenMoment.prices 4579 Bundle0572.v3 :=
  witness% EdenMoment.prices 4579 Zone572.valid3 Bundle0572.v3
private theorem check4579 : test 4579 Bundle0572.v3 (EdenMoment.prices 4579) pk4579.result = true := by decide +kernel
theorem ok4579 : Done EdenMoment.prices 4579 := ⟨Bundle0572.v3,pk4579,check4579⟩
theorem ready : Complete prices 4576 4580 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4576) (EdenMoment.single ok4577)) (EdenMoment.merge (EdenMoment.single ok4578) (EdenMoment.single ok4579)))
end TiltSeg1144
#print axioms TiltSeg1144.ready
