import TiltDB
import TiltImport
import Zone0427
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0855

private noncomputable def pk3420 : Packet EdenMoment.prices 3420 Bundle0427.v4 :=
  witness% EdenMoment.prices 3420 Zone427.valid4 Bundle0427.v4
private theorem check3420 : test 3420 Bundle0427.v4 (EdenMoment.prices 3420) pk3420.result = true := by decide +kernel
theorem ok3420 : Done EdenMoment.prices 3420 := ⟨Bundle0427.v4,pk3420,check3420⟩

private noncomputable def pk3421 : Packet EdenMoment.prices 3421 Bundle0427.v5 :=
  witness% EdenMoment.prices 3421 Zone427.valid5 Bundle0427.v5
private theorem check3421 : test 3421 Bundle0427.v5 (EdenMoment.prices 3421) pk3421.result = true := by decide +kernel
theorem ok3421 : Done EdenMoment.prices 3421 := ⟨Bundle0427.v5,pk3421,check3421⟩

private noncomputable def pk3422 : Packet EdenMoment.prices 3422 Bundle0427.v6 :=
  witness% EdenMoment.prices 3422 Zone427.valid6 Bundle0427.v6
private theorem check3422 : test 3422 Bundle0427.v6 (EdenMoment.prices 3422) pk3422.result = true := by decide +kernel
theorem ok3422 : Done EdenMoment.prices 3422 := ⟨Bundle0427.v6,pk3422,check3422⟩

private noncomputable def pk3423 : Packet EdenMoment.prices 3423 Bundle0427.v7 :=
  witness% EdenMoment.prices 3423 Zone427.valid7 Bundle0427.v7
private theorem check3423 : test 3423 Bundle0427.v7 (EdenMoment.prices 3423) pk3423.result = true := by decide +kernel
theorem ok3423 : Done EdenMoment.prices 3423 := ⟨Bundle0427.v7,pk3423,check3423⟩
theorem ready : Complete prices 3420 3424 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3420) (EdenMoment.single ok3421)) (EdenMoment.merge (EdenMoment.single ok3422) (EdenMoment.single ok3423)))
end TiltSeg0855
#print axioms TiltSeg0855.ready
