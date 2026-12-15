import TiltDB
import TiltImport
import Zone0265
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0530

private noncomputable def pk2120 : Packet EdenMoment.prices 2120 Bundle0265.v0 :=
  witness% EdenMoment.prices 2120 Zone265.valid0 Bundle0265.v0
private theorem check2120 : test 2120 Bundle0265.v0 (EdenMoment.prices 2120) pk2120.result = true := by decide +kernel
theorem ok2120 : Done EdenMoment.prices 2120 := ⟨Bundle0265.v0,pk2120,check2120⟩

private noncomputable def pk2121 : Packet EdenMoment.prices 2121 Bundle0265.v1 :=
  witness% EdenMoment.prices 2121 Zone265.valid1 Bundle0265.v1
private theorem check2121 : test 2121 Bundle0265.v1 (EdenMoment.prices 2121) pk2121.result = true := by decide +kernel
theorem ok2121 : Done EdenMoment.prices 2121 := ⟨Bundle0265.v1,pk2121,check2121⟩

private noncomputable def pk2122 : Packet EdenMoment.prices 2122 Bundle0265.v2 :=
  witness% EdenMoment.prices 2122 Zone265.valid2 Bundle0265.v2
private theorem check2122 : test 2122 Bundle0265.v2 (EdenMoment.prices 2122) pk2122.result = true := by decide +kernel
theorem ok2122 : Done EdenMoment.prices 2122 := ⟨Bundle0265.v2,pk2122,check2122⟩

private noncomputable def pk2123 : Packet EdenMoment.prices 2123 Bundle0265.v3 :=
  witness% EdenMoment.prices 2123 Zone265.valid3 Bundle0265.v3
private theorem check2123 : test 2123 Bundle0265.v3 (EdenMoment.prices 2123) pk2123.result = true := by decide +kernel
theorem ok2123 : Done EdenMoment.prices 2123 := ⟨Bundle0265.v3,pk2123,check2123⟩
theorem ready : Complete prices 2120 2124 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2120) (EdenMoment.single ok2121)) (EdenMoment.merge (EdenMoment.single ok2122) (EdenMoment.single ok2123)))
end TiltSeg0530
#print axioms TiltSeg0530.ready
