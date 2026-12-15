import TiltDB
import TiltImport
import Zone0413
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0826

private noncomputable def pk3304 : Packet EdenMoment.prices 3304 Bundle0413.v0 :=
  witness% EdenMoment.prices 3304 Zone413.valid0 Bundle0413.v0
private theorem check3304 : test 3304 Bundle0413.v0 (EdenMoment.prices 3304) pk3304.result = true := by decide +kernel
theorem ok3304 : Done EdenMoment.prices 3304 := ⟨Bundle0413.v0,pk3304,check3304⟩

private noncomputable def pk3305 : Packet EdenMoment.prices 3305 Bundle0413.v1 :=
  witness% EdenMoment.prices 3305 Zone413.valid1 Bundle0413.v1
private theorem check3305 : test 3305 Bundle0413.v1 (EdenMoment.prices 3305) pk3305.result = true := by decide +kernel
theorem ok3305 : Done EdenMoment.prices 3305 := ⟨Bundle0413.v1,pk3305,check3305⟩

private noncomputable def pk3306 : Packet EdenMoment.prices 3306 Bundle0413.v2 :=
  witness% EdenMoment.prices 3306 Zone413.valid2 Bundle0413.v2
private theorem check3306 : test 3306 Bundle0413.v2 (EdenMoment.prices 3306) pk3306.result = true := by decide +kernel
theorem ok3306 : Done EdenMoment.prices 3306 := ⟨Bundle0413.v2,pk3306,check3306⟩

private noncomputable def pk3307 : Packet EdenMoment.prices 3307 Bundle0413.v3 :=
  witness% EdenMoment.prices 3307 Zone413.valid3 Bundle0413.v3
private theorem check3307 : test 3307 Bundle0413.v3 (EdenMoment.prices 3307) pk3307.result = true := by decide +kernel
theorem ok3307 : Done EdenMoment.prices 3307 := ⟨Bundle0413.v3,pk3307,check3307⟩
theorem ready : Complete prices 3304 3308 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3304) (EdenMoment.single ok3305)) (EdenMoment.merge (EdenMoment.single ok3306) (EdenMoment.single ok3307)))
end TiltSeg0826
#print axioms TiltSeg0826.ready
