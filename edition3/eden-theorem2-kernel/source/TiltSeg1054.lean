import TiltDB
import TiltImport
import Zone0527
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1054

private noncomputable def pk4216 : Packet EdenMoment.prices 4216 Bundle0527.v0 :=
  witness% EdenMoment.prices 4216 Zone527.valid0 Bundle0527.v0
private theorem check4216 : test 4216 Bundle0527.v0 (EdenMoment.prices 4216) pk4216.result = true := by decide +kernel
theorem ok4216 : Done EdenMoment.prices 4216 := ⟨Bundle0527.v0,pk4216,check4216⟩

private noncomputable def pk4217 : Packet EdenMoment.prices 4217 Bundle0527.v1 :=
  witness% EdenMoment.prices 4217 Zone527.valid1 Bundle0527.v1
private theorem check4217 : test 4217 Bundle0527.v1 (EdenMoment.prices 4217) pk4217.result = true := by decide +kernel
theorem ok4217 : Done EdenMoment.prices 4217 := ⟨Bundle0527.v1,pk4217,check4217⟩

private noncomputable def pk4218 : Packet EdenMoment.prices 4218 Bundle0527.v2 :=
  witness% EdenMoment.prices 4218 Zone527.valid2 Bundle0527.v2
private theorem check4218 : test 4218 Bundle0527.v2 (EdenMoment.prices 4218) pk4218.result = true := by decide +kernel
theorem ok4218 : Done EdenMoment.prices 4218 := ⟨Bundle0527.v2,pk4218,check4218⟩

private noncomputable def pk4219 : Packet EdenMoment.prices 4219 Bundle0527.v3 :=
  witness% EdenMoment.prices 4219 Zone527.valid3 Bundle0527.v3
private theorem check4219 : test 4219 Bundle0527.v3 (EdenMoment.prices 4219) pk4219.result = true := by decide +kernel
theorem ok4219 : Done EdenMoment.prices 4219 := ⟨Bundle0527.v3,pk4219,check4219⟩
theorem ready : Complete prices 4216 4220 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4216) (EdenMoment.single ok4217)) (EdenMoment.merge (EdenMoment.single ok4218) (EdenMoment.single ok4219)))
end TiltSeg1054
#print axioms TiltSeg1054.ready
