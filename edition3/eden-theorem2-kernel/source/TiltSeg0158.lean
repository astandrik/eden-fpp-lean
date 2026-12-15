import TiltDB
import TiltImport
import Zone0079
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0158

private noncomputable def pk632 : Packet EdenMoment.prices 632 Bundle0079.v0 :=
  witness% EdenMoment.prices 632 Zone79.valid0 Bundle0079.v0
private theorem check632 : test 632 Bundle0079.v0 (EdenMoment.prices 632) pk632.result = true := by decide +kernel
theorem ok632 : Done EdenMoment.prices 632 := ⟨Bundle0079.v0,pk632,check632⟩

private noncomputable def pk633 : Packet EdenMoment.prices 633 Bundle0079.v1 :=
  witness% EdenMoment.prices 633 Zone79.valid1 Bundle0079.v1
private theorem check633 : test 633 Bundle0079.v1 (EdenMoment.prices 633) pk633.result = true := by decide +kernel
theorem ok633 : Done EdenMoment.prices 633 := ⟨Bundle0079.v1,pk633,check633⟩

private noncomputable def pk634 : Packet EdenMoment.prices 634 Bundle0079.v2 :=
  witness% EdenMoment.prices 634 Zone79.valid2 Bundle0079.v2
private theorem check634 : test 634 Bundle0079.v2 (EdenMoment.prices 634) pk634.result = true := by decide +kernel
theorem ok634 : Done EdenMoment.prices 634 := ⟨Bundle0079.v2,pk634,check634⟩

private noncomputable def pk635 : Packet EdenMoment.prices 635 Bundle0079.v3 :=
  witness% EdenMoment.prices 635 Zone79.valid3 Bundle0079.v3
private theorem check635 : test 635 Bundle0079.v3 (EdenMoment.prices 635) pk635.result = true := by decide +kernel
theorem ok635 : Done EdenMoment.prices 635 := ⟨Bundle0079.v3,pk635,check635⟩
theorem ready : Complete prices 632 636 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok632) (EdenMoment.single ok633)) (EdenMoment.merge (EdenMoment.single ok634) (EdenMoment.single ok635)))
end TiltSeg0158
#print axioms TiltSeg0158.ready
