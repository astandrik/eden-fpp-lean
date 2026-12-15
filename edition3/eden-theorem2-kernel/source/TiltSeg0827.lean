import TiltDB
import TiltImport
import Zone0413
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0827

private noncomputable def pk3308 : Packet EdenMoment.prices 3308 Bundle0413.v4 :=
  witness% EdenMoment.prices 3308 Zone413.valid4 Bundle0413.v4
private theorem check3308 : test 3308 Bundle0413.v4 (EdenMoment.prices 3308) pk3308.result = true := by decide +kernel
theorem ok3308 : Done EdenMoment.prices 3308 := ⟨Bundle0413.v4,pk3308,check3308⟩

private noncomputable def pk3309 : Packet EdenMoment.prices 3309 Bundle0413.v5 :=
  witness% EdenMoment.prices 3309 Zone413.valid5 Bundle0413.v5
private theorem check3309 : test 3309 Bundle0413.v5 (EdenMoment.prices 3309) pk3309.result = true := by decide +kernel
theorem ok3309 : Done EdenMoment.prices 3309 := ⟨Bundle0413.v5,pk3309,check3309⟩

private noncomputable def pk3310 : Packet EdenMoment.prices 3310 Bundle0413.v6 :=
  witness% EdenMoment.prices 3310 Zone413.valid6 Bundle0413.v6
private theorem check3310 : test 3310 Bundle0413.v6 (EdenMoment.prices 3310) pk3310.result = true := by decide +kernel
theorem ok3310 : Done EdenMoment.prices 3310 := ⟨Bundle0413.v6,pk3310,check3310⟩

private noncomputable def pk3311 : Packet EdenMoment.prices 3311 Bundle0413.v7 :=
  witness% EdenMoment.prices 3311 Zone413.valid7 Bundle0413.v7
private theorem check3311 : test 3311 Bundle0413.v7 (EdenMoment.prices 3311) pk3311.result = true := by decide +kernel
theorem ok3311 : Done EdenMoment.prices 3311 := ⟨Bundle0413.v7,pk3311,check3311⟩
theorem ready : Complete prices 3308 3312 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3308) (EdenMoment.single ok3309)) (EdenMoment.merge (EdenMoment.single ok3310) (EdenMoment.single ok3311)))
end TiltSeg0827
#print axioms TiltSeg0827.ready
