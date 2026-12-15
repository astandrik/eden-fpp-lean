import TiltDB
import TiltImport
import Zone0442
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0885

private noncomputable def pk3540 : Packet EdenMoment.prices 3540 Bundle0442.v4 :=
  witness% EdenMoment.prices 3540 Zone442.valid4 Bundle0442.v4
private theorem check3540 : test 3540 Bundle0442.v4 (EdenMoment.prices 3540) pk3540.result = true := by decide +kernel
theorem ok3540 : Done EdenMoment.prices 3540 := ⟨Bundle0442.v4,pk3540,check3540⟩

private noncomputable def pk3541 : Packet EdenMoment.prices 3541 Bundle0442.v5 :=
  witness% EdenMoment.prices 3541 Zone442.valid5 Bundle0442.v5
private theorem check3541 : test 3541 Bundle0442.v5 (EdenMoment.prices 3541) pk3541.result = true := by decide +kernel
theorem ok3541 : Done EdenMoment.prices 3541 := ⟨Bundle0442.v5,pk3541,check3541⟩

private noncomputable def pk3542 : Packet EdenMoment.prices 3542 Bundle0442.v6 :=
  witness% EdenMoment.prices 3542 Zone442.valid6 Bundle0442.v6
private theorem check3542 : test 3542 Bundle0442.v6 (EdenMoment.prices 3542) pk3542.result = true := by decide +kernel
theorem ok3542 : Done EdenMoment.prices 3542 := ⟨Bundle0442.v6,pk3542,check3542⟩

private noncomputable def pk3543 : Packet EdenMoment.prices 3543 Bundle0442.v7 :=
  witness% EdenMoment.prices 3543 Zone442.valid7 Bundle0442.v7
private theorem check3543 : test 3543 Bundle0442.v7 (EdenMoment.prices 3543) pk3543.result = true := by decide +kernel
theorem ok3543 : Done EdenMoment.prices 3543 := ⟨Bundle0442.v7,pk3543,check3543⟩
theorem ready : Complete prices 3540 3544 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3540) (EdenMoment.single ok3541)) (EdenMoment.merge (EdenMoment.single ok3542) (EdenMoment.single ok3543)))
end TiltSeg0885
#print axioms TiltSeg0885.ready
