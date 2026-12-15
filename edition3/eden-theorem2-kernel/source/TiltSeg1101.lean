import TiltDB
import TiltImport
import Zone0550
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1101

private noncomputable def pk4404 : Packet EdenMoment.prices 4404 Bundle0550.v4 :=
  witness% EdenMoment.prices 4404 Zone550.valid4 Bundle0550.v4
private theorem check4404 : test 4404 Bundle0550.v4 (EdenMoment.prices 4404) pk4404.result = true := by decide +kernel
theorem ok4404 : Done EdenMoment.prices 4404 := ⟨Bundle0550.v4,pk4404,check4404⟩

private noncomputable def pk4405 : Packet EdenMoment.prices 4405 Bundle0550.v5 :=
  witness% EdenMoment.prices 4405 Zone550.valid5 Bundle0550.v5
private theorem check4405 : test 4405 Bundle0550.v5 (EdenMoment.prices 4405) pk4405.result = true := by decide +kernel
theorem ok4405 : Done EdenMoment.prices 4405 := ⟨Bundle0550.v5,pk4405,check4405⟩

private noncomputable def pk4406 : Packet EdenMoment.prices 4406 Bundle0550.v6 :=
  witness% EdenMoment.prices 4406 Zone550.valid6 Bundle0550.v6
private theorem check4406 : test 4406 Bundle0550.v6 (EdenMoment.prices 4406) pk4406.result = true := by decide +kernel
theorem ok4406 : Done EdenMoment.prices 4406 := ⟨Bundle0550.v6,pk4406,check4406⟩

private noncomputable def pk4407 : Packet EdenMoment.prices 4407 Bundle0550.v7 :=
  witness% EdenMoment.prices 4407 Zone550.valid7 Bundle0550.v7
private theorem check4407 : test 4407 Bundle0550.v7 (EdenMoment.prices 4407) pk4407.result = true := by decide +kernel
theorem ok4407 : Done EdenMoment.prices 4407 := ⟨Bundle0550.v7,pk4407,check4407⟩
theorem ready : Complete prices 4404 4408 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4404) (EdenMoment.single ok4405)) (EdenMoment.merge (EdenMoment.single ok4406) (EdenMoment.single ok4407)))
end TiltSeg1101
#print axioms TiltSeg1101.ready
