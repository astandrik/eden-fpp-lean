import TiltDB
import TiltImport
import Zone0559
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1119

private noncomputable def pk4476 : Packet EdenMoment.prices 4476 Bundle0559.v4 :=
  witness% EdenMoment.prices 4476 Zone559.valid4 Bundle0559.v4
private theorem check4476 : test 4476 Bundle0559.v4 (EdenMoment.prices 4476) pk4476.result = true := by decide +kernel
theorem ok4476 : Done EdenMoment.prices 4476 := ⟨Bundle0559.v4,pk4476,check4476⟩

private noncomputable def pk4477 : Packet EdenMoment.prices 4477 Bundle0559.v5 :=
  witness% EdenMoment.prices 4477 Zone559.valid5 Bundle0559.v5
private theorem check4477 : test 4477 Bundle0559.v5 (EdenMoment.prices 4477) pk4477.result = true := by decide +kernel
theorem ok4477 : Done EdenMoment.prices 4477 := ⟨Bundle0559.v5,pk4477,check4477⟩

private noncomputable def pk4478 : Packet EdenMoment.prices 4478 Bundle0559.v6 :=
  witness% EdenMoment.prices 4478 Zone559.valid6 Bundle0559.v6
private theorem check4478 : test 4478 Bundle0559.v6 (EdenMoment.prices 4478) pk4478.result = true := by decide +kernel
theorem ok4478 : Done EdenMoment.prices 4478 := ⟨Bundle0559.v6,pk4478,check4478⟩

private noncomputable def pk4479 : Packet EdenMoment.prices 4479 Bundle0559.v7 :=
  witness% EdenMoment.prices 4479 Zone559.valid7 Bundle0559.v7
private theorem check4479 : test 4479 Bundle0559.v7 (EdenMoment.prices 4479) pk4479.result = true := by decide +kernel
theorem ok4479 : Done EdenMoment.prices 4479 := ⟨Bundle0559.v7,pk4479,check4479⟩
theorem ready : Complete prices 4476 4480 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4476) (EdenMoment.single ok4477)) (EdenMoment.merge (EdenMoment.single ok4478) (EdenMoment.single ok4479)))
end TiltSeg1119
#print axioms TiltSeg1119.ready
