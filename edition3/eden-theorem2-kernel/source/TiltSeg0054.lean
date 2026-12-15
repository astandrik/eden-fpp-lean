import TiltDB
import TiltImport
import Zone0027
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0054

private noncomputable def pk216 : Packet EdenMoment.prices 216 Bundle0027.v0 :=
  witness% EdenMoment.prices 216 Zone27.valid0 Bundle0027.v0
private theorem check216 : test 216 Bundle0027.v0 (EdenMoment.prices 216) pk216.result = true := by decide +kernel
theorem ok216 : Done EdenMoment.prices 216 := ⟨Bundle0027.v0,pk216,check216⟩

private noncomputable def pk217 : Packet EdenMoment.prices 217 Bundle0027.v1 :=
  witness% EdenMoment.prices 217 Zone27.valid1 Bundle0027.v1
private theorem check217 : test 217 Bundle0027.v1 (EdenMoment.prices 217) pk217.result = true := by decide +kernel
theorem ok217 : Done EdenMoment.prices 217 := ⟨Bundle0027.v1,pk217,check217⟩

private noncomputable def pk218 : Packet EdenMoment.prices 218 Bundle0027.v2 :=
  witness% EdenMoment.prices 218 Zone27.valid2 Bundle0027.v2
private theorem check218 : test 218 Bundle0027.v2 (EdenMoment.prices 218) pk218.result = true := by decide +kernel
theorem ok218 : Done EdenMoment.prices 218 := ⟨Bundle0027.v2,pk218,check218⟩

private noncomputable def pk219 : Packet EdenMoment.prices 219 Bundle0027.v3 :=
  witness% EdenMoment.prices 219 Zone27.valid3 Bundle0027.v3
private theorem check219 : test 219 Bundle0027.v3 (EdenMoment.prices 219) pk219.result = true := by decide +kernel
theorem ok219 : Done EdenMoment.prices 219 := ⟨Bundle0027.v3,pk219,check219⟩
theorem ready : Complete prices 216 220 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok216) (EdenMoment.single ok217)) (EdenMoment.merge (EdenMoment.single ok218) (EdenMoment.single ok219)))
end TiltSeg0054
#print axioms TiltSeg0054.ready
