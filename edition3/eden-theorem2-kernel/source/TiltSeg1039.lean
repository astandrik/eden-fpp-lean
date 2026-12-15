import TiltDB
import TiltImport
import Zone0519
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1039

private noncomputable def pk4156 : Packet EdenMoment.prices 4156 Bundle0519.v4 :=
  witness% EdenMoment.prices 4156 Zone519.valid4 Bundle0519.v4
private theorem check4156 : test 4156 Bundle0519.v4 (EdenMoment.prices 4156) pk4156.result = true := by decide +kernel
theorem ok4156 : Done EdenMoment.prices 4156 := ⟨Bundle0519.v4,pk4156,check4156⟩

private noncomputable def pk4157 : Packet EdenMoment.prices 4157 Bundle0519.v5 :=
  witness% EdenMoment.prices 4157 Zone519.valid5 Bundle0519.v5
private theorem check4157 : test 4157 Bundle0519.v5 (EdenMoment.prices 4157) pk4157.result = true := by decide +kernel
theorem ok4157 : Done EdenMoment.prices 4157 := ⟨Bundle0519.v5,pk4157,check4157⟩

private noncomputable def pk4158 : Packet EdenMoment.prices 4158 Bundle0519.v6 :=
  witness% EdenMoment.prices 4158 Zone519.valid6 Bundle0519.v6
private theorem check4158 : test 4158 Bundle0519.v6 (EdenMoment.prices 4158) pk4158.result = true := by decide +kernel
theorem ok4158 : Done EdenMoment.prices 4158 := ⟨Bundle0519.v6,pk4158,check4158⟩

private noncomputable def pk4159 : Packet EdenMoment.prices 4159 Bundle0519.v7 :=
  witness% EdenMoment.prices 4159 Zone519.valid7 Bundle0519.v7
private theorem check4159 : test 4159 Bundle0519.v7 (EdenMoment.prices 4159) pk4159.result = true := by decide +kernel
theorem ok4159 : Done EdenMoment.prices 4159 := ⟨Bundle0519.v7,pk4159,check4159⟩
theorem ready : Complete prices 4156 4160 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4156) (EdenMoment.single ok4157)) (EdenMoment.merge (EdenMoment.single ok4158) (EdenMoment.single ok4159)))
end TiltSeg1039
#print axioms TiltSeg1039.ready
