import TiltDB
import TiltImport
import Zone0558
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1116

private noncomputable def pk4464 : Packet EdenMoment.prices 4464 Bundle0558.v0 :=
  witness% EdenMoment.prices 4464 Zone558.valid0 Bundle0558.v0
private theorem check4464 : test 4464 Bundle0558.v0 (EdenMoment.prices 4464) pk4464.result = true := by decide +kernel
theorem ok4464 : Done EdenMoment.prices 4464 := ⟨Bundle0558.v0,pk4464,check4464⟩

private noncomputable def pk4465 : Packet EdenMoment.prices 4465 Bundle0558.v1 :=
  witness% EdenMoment.prices 4465 Zone558.valid1 Bundle0558.v1
private theorem check4465 : test 4465 Bundle0558.v1 (EdenMoment.prices 4465) pk4465.result = true := by decide +kernel
theorem ok4465 : Done EdenMoment.prices 4465 := ⟨Bundle0558.v1,pk4465,check4465⟩

private noncomputable def pk4466 : Packet EdenMoment.prices 4466 Bundle0558.v2 :=
  witness% EdenMoment.prices 4466 Zone558.valid2 Bundle0558.v2
private theorem check4466 : test 4466 Bundle0558.v2 (EdenMoment.prices 4466) pk4466.result = true := by decide +kernel
theorem ok4466 : Done EdenMoment.prices 4466 := ⟨Bundle0558.v2,pk4466,check4466⟩

private noncomputable def pk4467 : Packet EdenMoment.prices 4467 Bundle0558.v3 :=
  witness% EdenMoment.prices 4467 Zone558.valid3 Bundle0558.v3
private theorem check4467 : test 4467 Bundle0558.v3 (EdenMoment.prices 4467) pk4467.result = true := by decide +kernel
theorem ok4467 : Done EdenMoment.prices 4467 := ⟨Bundle0558.v3,pk4467,check4467⟩
theorem ready : Complete prices 4464 4468 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4464) (EdenMoment.single ok4465)) (EdenMoment.merge (EdenMoment.single ok4466) (EdenMoment.single ok4467)))
end TiltSeg1116
#print axioms TiltSeg1116.ready
