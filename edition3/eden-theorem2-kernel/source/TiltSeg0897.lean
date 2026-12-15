import TiltDB
import TiltImport
import Zone0448
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0897

private noncomputable def pk3588 : Packet EdenMoment.prices 3588 Bundle0448.v4 :=
  witness% EdenMoment.prices 3588 Zone448.valid4 Bundle0448.v4
private theorem check3588 : test 3588 Bundle0448.v4 (EdenMoment.prices 3588) pk3588.result = true := by decide +kernel
theorem ok3588 : Done EdenMoment.prices 3588 := ⟨Bundle0448.v4,pk3588,check3588⟩

private noncomputable def pk3589 : Packet EdenMoment.prices 3589 Bundle0448.v5 :=
  witness% EdenMoment.prices 3589 Zone448.valid5 Bundle0448.v5
private theorem check3589 : test 3589 Bundle0448.v5 (EdenMoment.prices 3589) pk3589.result = true := by decide +kernel
theorem ok3589 : Done EdenMoment.prices 3589 := ⟨Bundle0448.v5,pk3589,check3589⟩

private noncomputable def pk3590 : Packet EdenMoment.prices 3590 Bundle0448.v6 :=
  witness% EdenMoment.prices 3590 Zone448.valid6 Bundle0448.v6
private theorem check3590 : test 3590 Bundle0448.v6 (EdenMoment.prices 3590) pk3590.result = true := by decide +kernel
theorem ok3590 : Done EdenMoment.prices 3590 := ⟨Bundle0448.v6,pk3590,check3590⟩

private noncomputable def pk3591 : Packet EdenMoment.prices 3591 Bundle0448.v7 :=
  witness% EdenMoment.prices 3591 Zone448.valid7 Bundle0448.v7
private theorem check3591 : test 3591 Bundle0448.v7 (EdenMoment.prices 3591) pk3591.result = true := by decide +kernel
theorem ok3591 : Done EdenMoment.prices 3591 := ⟨Bundle0448.v7,pk3591,check3591⟩
theorem ready : Complete prices 3588 3592 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3588) (EdenMoment.single ok3589)) (EdenMoment.merge (EdenMoment.single ok3590) (EdenMoment.single ok3591)))
end TiltSeg0897
#print axioms TiltSeg0897.ready
