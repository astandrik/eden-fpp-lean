import TiltDB
import TiltImport
import Zone0329
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0658

private noncomputable def pk2632 : Packet EdenMoment.prices 2632 Bundle0329.v0 :=
  witness% EdenMoment.prices 2632 Zone329.valid0 Bundle0329.v0
private theorem check2632 : test 2632 Bundle0329.v0 (EdenMoment.prices 2632) pk2632.result = true := by decide +kernel
theorem ok2632 : Done EdenMoment.prices 2632 := ⟨Bundle0329.v0,pk2632,check2632⟩

private noncomputable def pk2633 : Packet EdenMoment.prices 2633 Bundle0329.v1 :=
  witness% EdenMoment.prices 2633 Zone329.valid1 Bundle0329.v1
private theorem check2633 : test 2633 Bundle0329.v1 (EdenMoment.prices 2633) pk2633.result = true := by decide +kernel
theorem ok2633 : Done EdenMoment.prices 2633 := ⟨Bundle0329.v1,pk2633,check2633⟩

private noncomputable def pk2634 : Packet EdenMoment.prices 2634 Bundle0329.v2 :=
  witness% EdenMoment.prices 2634 Zone329.valid2 Bundle0329.v2
private theorem check2634 : test 2634 Bundle0329.v2 (EdenMoment.prices 2634) pk2634.result = true := by decide +kernel
theorem ok2634 : Done EdenMoment.prices 2634 := ⟨Bundle0329.v2,pk2634,check2634⟩

private noncomputable def pk2635 : Packet EdenMoment.prices 2635 Bundle0329.v3 :=
  witness% EdenMoment.prices 2635 Zone329.valid3 Bundle0329.v3
private theorem check2635 : test 2635 Bundle0329.v3 (EdenMoment.prices 2635) pk2635.result = true := by decide +kernel
theorem ok2635 : Done EdenMoment.prices 2635 := ⟨Bundle0329.v3,pk2635,check2635⟩
theorem ready : Complete prices 2632 2636 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2632) (EdenMoment.single ok2633)) (EdenMoment.merge (EdenMoment.single ok2634) (EdenMoment.single ok2635)))
end TiltSeg0658
#print axioms TiltSeg0658.ready
