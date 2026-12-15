import TiltDB
import TiltImport
import Zone0032
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0065

private noncomputable def pk260 : Packet EdenMoment.prices 260 Bundle0032.v4 :=
  witness% EdenMoment.prices 260 Zone32.valid4 Bundle0032.v4
private theorem check260 : test 260 Bundle0032.v4 (EdenMoment.prices 260) pk260.result = true := by decide +kernel
theorem ok260 : Done EdenMoment.prices 260 := ⟨Bundle0032.v4,pk260,check260⟩

private noncomputable def pk261 : Packet EdenMoment.prices 261 Bundle0032.v5 :=
  witness% EdenMoment.prices 261 Zone32.valid5 Bundle0032.v5
private theorem check261 : test 261 Bundle0032.v5 (EdenMoment.prices 261) pk261.result = true := by decide +kernel
theorem ok261 : Done EdenMoment.prices 261 := ⟨Bundle0032.v5,pk261,check261⟩

private noncomputable def pk262 : Packet EdenMoment.prices 262 Bundle0032.v6 :=
  witness% EdenMoment.prices 262 Zone32.valid6 Bundle0032.v6
private theorem check262 : test 262 Bundle0032.v6 (EdenMoment.prices 262) pk262.result = true := by decide +kernel
theorem ok262 : Done EdenMoment.prices 262 := ⟨Bundle0032.v6,pk262,check262⟩

private noncomputable def pk263 : Packet EdenMoment.prices 263 Bundle0032.v7 :=
  witness% EdenMoment.prices 263 Zone32.valid7 Bundle0032.v7
private theorem check263 : test 263 Bundle0032.v7 (EdenMoment.prices 263) pk263.result = true := by decide +kernel
theorem ok263 : Done EdenMoment.prices 263 := ⟨Bundle0032.v7,pk263,check263⟩
theorem ready : Complete prices 260 264 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok260) (EdenMoment.single ok261)) (EdenMoment.merge (EdenMoment.single ok262) (EdenMoment.single ok263)))
end TiltSeg0065
#print axioms TiltSeg0065.ready
