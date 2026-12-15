import TiltDB
import TiltImport
import Zone0004
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0009

private noncomputable def pk36 : Packet EdenMoment.prices 36 Bundle0004.v4 :=
  witness% EdenMoment.prices 36 Zone4.valid4 Bundle0004.v4
private theorem check36 : test 36 Bundle0004.v4 (EdenMoment.prices 36) pk36.result = true := by decide +kernel
theorem ok36 : Done EdenMoment.prices 36 := ⟨Bundle0004.v4,pk36,check36⟩

private noncomputable def pk37 : Packet EdenMoment.prices 37 Bundle0004.v5 :=
  witness% EdenMoment.prices 37 Zone4.valid5 Bundle0004.v5
private theorem check37 : test 37 Bundle0004.v5 (EdenMoment.prices 37) pk37.result = true := by decide +kernel
theorem ok37 : Done EdenMoment.prices 37 := ⟨Bundle0004.v5,pk37,check37⟩

private noncomputable def pk38 : Packet EdenMoment.prices 38 Bundle0004.v6 :=
  witness% EdenMoment.prices 38 Zone4.valid6 Bundle0004.v6
private theorem check38 : test 38 Bundle0004.v6 (EdenMoment.prices 38) pk38.result = true := by decide +kernel
theorem ok38 : Done EdenMoment.prices 38 := ⟨Bundle0004.v6,pk38,check38⟩

private noncomputable def pk39 : Packet EdenMoment.prices 39 Bundle0004.v7 :=
  witness% EdenMoment.prices 39 Zone4.valid7 Bundle0004.v7
private theorem check39 : test 39 Bundle0004.v7 (EdenMoment.prices 39) pk39.result = true := by decide +kernel
theorem ok39 : Done EdenMoment.prices 39 := ⟨Bundle0004.v7,pk39,check39⟩
theorem ready : Complete prices 36 40 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok36) (EdenMoment.single ok37)) (EdenMoment.merge (EdenMoment.single ok38) (EdenMoment.single ok39)))
end TiltSeg0009
#print axioms TiltSeg0009.ready
