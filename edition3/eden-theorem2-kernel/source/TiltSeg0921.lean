import TiltDB
import TiltImport
import Zone0460
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0921

private noncomputable def pk3684 : Packet EdenMoment.prices 3684 Bundle0460.v4 :=
  witness% EdenMoment.prices 3684 Zone460.valid4 Bundle0460.v4
private theorem check3684 : test 3684 Bundle0460.v4 (EdenMoment.prices 3684) pk3684.result = true := by decide +kernel
theorem ok3684 : Done EdenMoment.prices 3684 := ⟨Bundle0460.v4,pk3684,check3684⟩

private noncomputable def pk3685 : Packet EdenMoment.prices 3685 Bundle0460.v5 :=
  witness% EdenMoment.prices 3685 Zone460.valid5 Bundle0460.v5
private theorem check3685 : test 3685 Bundle0460.v5 (EdenMoment.prices 3685) pk3685.result = true := by decide +kernel
theorem ok3685 : Done EdenMoment.prices 3685 := ⟨Bundle0460.v5,pk3685,check3685⟩

private noncomputable def pk3686 : Packet EdenMoment.prices 3686 Bundle0460.v6 :=
  witness% EdenMoment.prices 3686 Zone460.valid6 Bundle0460.v6
private theorem check3686 : test 3686 Bundle0460.v6 (EdenMoment.prices 3686) pk3686.result = true := by decide +kernel
theorem ok3686 : Done EdenMoment.prices 3686 := ⟨Bundle0460.v6,pk3686,check3686⟩

private noncomputable def pk3687 : Packet EdenMoment.prices 3687 Bundle0460.v7 :=
  witness% EdenMoment.prices 3687 Zone460.valid7 Bundle0460.v7
private theorem check3687 : test 3687 Bundle0460.v7 (EdenMoment.prices 3687) pk3687.result = true := by decide +kernel
theorem ok3687 : Done EdenMoment.prices 3687 := ⟨Bundle0460.v7,pk3687,check3687⟩
theorem ready : Complete prices 3684 3688 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3684) (EdenMoment.single ok3685)) (EdenMoment.merge (EdenMoment.single ok3686) (EdenMoment.single ok3687)))
end TiltSeg0921
#print axioms TiltSeg0921.ready
