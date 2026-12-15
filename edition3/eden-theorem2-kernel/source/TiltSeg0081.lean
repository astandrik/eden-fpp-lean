import TiltDB
import TiltImport
import Zone0040
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0081

private noncomputable def pk324 : Packet EdenMoment.prices 324 Bundle0040.v4 :=
  witness% EdenMoment.prices 324 Zone40.valid4 Bundle0040.v4
private theorem check324 : test 324 Bundle0040.v4 (EdenMoment.prices 324) pk324.result = true := by decide +kernel
theorem ok324 : Done EdenMoment.prices 324 := ⟨Bundle0040.v4,pk324,check324⟩

private noncomputable def pk325 : Packet EdenMoment.prices 325 Bundle0040.v5 :=
  witness% EdenMoment.prices 325 Zone40.valid5 Bundle0040.v5
private theorem check325 : test 325 Bundle0040.v5 (EdenMoment.prices 325) pk325.result = true := by decide +kernel
theorem ok325 : Done EdenMoment.prices 325 := ⟨Bundle0040.v5,pk325,check325⟩

private noncomputable def pk326 : Packet EdenMoment.prices 326 Bundle0040.v6 :=
  witness% EdenMoment.prices 326 Zone40.valid6 Bundle0040.v6
private theorem check326 : test 326 Bundle0040.v6 (EdenMoment.prices 326) pk326.result = true := by decide +kernel
theorem ok326 : Done EdenMoment.prices 326 := ⟨Bundle0040.v6,pk326,check326⟩

private noncomputable def pk327 : Packet EdenMoment.prices 327 Bundle0040.v7 :=
  witness% EdenMoment.prices 327 Zone40.valid7 Bundle0040.v7
private theorem check327 : test 327 Bundle0040.v7 (EdenMoment.prices 327) pk327.result = true := by decide +kernel
theorem ok327 : Done EdenMoment.prices 327 := ⟨Bundle0040.v7,pk327,check327⟩
theorem ready : Complete prices 324 328 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok324) (EdenMoment.single ok325)) (EdenMoment.merge (EdenMoment.single ok326) (EdenMoment.single ok327)))
end TiltSeg0081
#print axioms TiltSeg0081.ready
