import TiltDB
import TiltImport
import Zone0579
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1158

private noncomputable def pk4632 : Packet EdenMoment.prices 4632 Bundle0579.v0 :=
  witness% EdenMoment.prices 4632 Zone579.valid0 Bundle0579.v0
private theorem check4632 : test 4632 Bundle0579.v0 (EdenMoment.prices 4632) pk4632.result = true := by decide +kernel
theorem ok4632 : Done EdenMoment.prices 4632 := ⟨Bundle0579.v0,pk4632,check4632⟩

private noncomputable def pk4633 : Packet EdenMoment.prices 4633 Bundle0579.v1 :=
  witness% EdenMoment.prices 4633 Zone579.valid1 Bundle0579.v1
private theorem check4633 : test 4633 Bundle0579.v1 (EdenMoment.prices 4633) pk4633.result = true := by decide +kernel
theorem ok4633 : Done EdenMoment.prices 4633 := ⟨Bundle0579.v1,pk4633,check4633⟩

private noncomputable def pk4634 : Packet EdenMoment.prices 4634 Bundle0579.v2 :=
  witness% EdenMoment.prices 4634 Zone579.valid2 Bundle0579.v2
private theorem check4634 : test 4634 Bundle0579.v2 (EdenMoment.prices 4634) pk4634.result = true := by decide +kernel
theorem ok4634 : Done EdenMoment.prices 4634 := ⟨Bundle0579.v2,pk4634,check4634⟩

private noncomputable def pk4635 : Packet EdenMoment.prices 4635 Bundle0579.v3 :=
  witness% EdenMoment.prices 4635 Zone579.valid3 Bundle0579.v3
private theorem check4635 : test 4635 Bundle0579.v3 (EdenMoment.prices 4635) pk4635.result = true := by decide +kernel
theorem ok4635 : Done EdenMoment.prices 4635 := ⟨Bundle0579.v3,pk4635,check4635⟩
theorem ready : Complete prices 4632 4636 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4632) (EdenMoment.single ok4633)) (EdenMoment.merge (EdenMoment.single ok4634) (EdenMoment.single ok4635)))
end TiltSeg1158
#print axioms TiltSeg1158.ready
