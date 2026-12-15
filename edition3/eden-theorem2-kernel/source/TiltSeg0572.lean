import TiltDB
import TiltImport
import Zone0286
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0572

private noncomputable def pk2288 : Packet EdenMoment.prices 2288 Bundle0286.v0 :=
  witness% EdenMoment.prices 2288 Zone286.valid0 Bundle0286.v0
private theorem check2288 : test 2288 Bundle0286.v0 (EdenMoment.prices 2288) pk2288.result = true := by decide +kernel
theorem ok2288 : Done EdenMoment.prices 2288 := ⟨Bundle0286.v0,pk2288,check2288⟩

private noncomputable def pk2289 : Packet EdenMoment.prices 2289 Bundle0286.v1 :=
  witness% EdenMoment.prices 2289 Zone286.valid1 Bundle0286.v1
private theorem check2289 : test 2289 Bundle0286.v1 (EdenMoment.prices 2289) pk2289.result = true := by decide +kernel
theorem ok2289 : Done EdenMoment.prices 2289 := ⟨Bundle0286.v1,pk2289,check2289⟩

private noncomputable def pk2290 : Packet EdenMoment.prices 2290 Bundle0286.v2 :=
  witness% EdenMoment.prices 2290 Zone286.valid2 Bundle0286.v2
private theorem check2290 : test 2290 Bundle0286.v2 (EdenMoment.prices 2290) pk2290.result = true := by decide +kernel
theorem ok2290 : Done EdenMoment.prices 2290 := ⟨Bundle0286.v2,pk2290,check2290⟩

private noncomputable def pk2291 : Packet EdenMoment.prices 2291 Bundle0286.v3 :=
  witness% EdenMoment.prices 2291 Zone286.valid3 Bundle0286.v3
private theorem check2291 : test 2291 Bundle0286.v3 (EdenMoment.prices 2291) pk2291.result = true := by decide +kernel
theorem ok2291 : Done EdenMoment.prices 2291 := ⟨Bundle0286.v3,pk2291,check2291⟩
theorem ready : Complete prices 2288 2292 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2288) (EdenMoment.single ok2289)) (EdenMoment.merge (EdenMoment.single ok2290) (EdenMoment.single ok2291)))
end TiltSeg0572
#print axioms TiltSeg0572.ready
