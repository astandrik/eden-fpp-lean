import TiltDB
import TiltImport
import Zone0573
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1147

private noncomputable def pk4588 : Packet EdenMoment.prices 4588 Bundle0573.v4 :=
  witness% EdenMoment.prices 4588 Zone573.valid4 Bundle0573.v4
private theorem check4588 : test 4588 Bundle0573.v4 (EdenMoment.prices 4588) pk4588.result = true := by decide +kernel
theorem ok4588 : Done EdenMoment.prices 4588 := ⟨Bundle0573.v4,pk4588,check4588⟩

private noncomputable def pk4589 : Packet EdenMoment.prices 4589 Bundle0573.v5 :=
  witness% EdenMoment.prices 4589 Zone573.valid5 Bundle0573.v5
private theorem check4589 : test 4589 Bundle0573.v5 (EdenMoment.prices 4589) pk4589.result = true := by decide +kernel
theorem ok4589 : Done EdenMoment.prices 4589 := ⟨Bundle0573.v5,pk4589,check4589⟩

private noncomputable def pk4590 : Packet EdenMoment.prices 4590 Bundle0573.v6 :=
  witness% EdenMoment.prices 4590 Zone573.valid6 Bundle0573.v6
private theorem check4590 : test 4590 Bundle0573.v6 (EdenMoment.prices 4590) pk4590.result = true := by decide +kernel
theorem ok4590 : Done EdenMoment.prices 4590 := ⟨Bundle0573.v6,pk4590,check4590⟩

private noncomputable def pk4591 : Packet EdenMoment.prices 4591 Bundle0573.v7 :=
  witness% EdenMoment.prices 4591 Zone573.valid7 Bundle0573.v7
private theorem check4591 : test 4591 Bundle0573.v7 (EdenMoment.prices 4591) pk4591.result = true := by decide +kernel
theorem ok4591 : Done EdenMoment.prices 4591 := ⟨Bundle0573.v7,pk4591,check4591⟩
theorem ready : Complete prices 4588 4592 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4588) (EdenMoment.single ok4589)) (EdenMoment.merge (EdenMoment.single ok4590) (EdenMoment.single ok4591)))
end TiltSeg1147
#print axioms TiltSeg1147.ready
