import TiltDB
import TiltImport
import Zone0462
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0925

private noncomputable def pk3700 : Packet EdenMoment.prices 3700 Bundle0462.v4 :=
  witness% EdenMoment.prices 3700 Zone462.valid4 Bundle0462.v4
private theorem check3700 : test 3700 Bundle0462.v4 (EdenMoment.prices 3700) pk3700.result = true := by decide +kernel
theorem ok3700 : Done EdenMoment.prices 3700 := ⟨Bundle0462.v4,pk3700,check3700⟩

private noncomputable def pk3701 : Packet EdenMoment.prices 3701 Bundle0462.v5 :=
  witness% EdenMoment.prices 3701 Zone462.valid5 Bundle0462.v5
private theorem check3701 : test 3701 Bundle0462.v5 (EdenMoment.prices 3701) pk3701.result = true := by decide +kernel
theorem ok3701 : Done EdenMoment.prices 3701 := ⟨Bundle0462.v5,pk3701,check3701⟩

private noncomputable def pk3702 : Packet EdenMoment.prices 3702 Bundle0462.v6 :=
  witness% EdenMoment.prices 3702 Zone462.valid6 Bundle0462.v6
private theorem check3702 : test 3702 Bundle0462.v6 (EdenMoment.prices 3702) pk3702.result = true := by decide +kernel
theorem ok3702 : Done EdenMoment.prices 3702 := ⟨Bundle0462.v6,pk3702,check3702⟩

private noncomputable def pk3703 : Packet EdenMoment.prices 3703 Bundle0462.v7 :=
  witness% EdenMoment.prices 3703 Zone462.valid7 Bundle0462.v7
private theorem check3703 : test 3703 Bundle0462.v7 (EdenMoment.prices 3703) pk3703.result = true := by decide +kernel
theorem ok3703 : Done EdenMoment.prices 3703 := ⟨Bundle0462.v7,pk3703,check3703⟩
theorem ready : Complete prices 3700 3704 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3700) (EdenMoment.single ok3701)) (EdenMoment.merge (EdenMoment.single ok3702) (EdenMoment.single ok3703)))
end TiltSeg0925
#print axioms TiltSeg0925.ready
