import TiltDB
import TiltImport
import Zone0138
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0277

private noncomputable def pk1108 : Packet EdenMoment.prices 1108 Bundle0138.v4 :=
  witness% EdenMoment.prices 1108 Zone138.valid4 Bundle0138.v4
private theorem check1108 : test 1108 Bundle0138.v4 (EdenMoment.prices 1108) pk1108.result = true := by decide +kernel
theorem ok1108 : Done EdenMoment.prices 1108 := ⟨Bundle0138.v4,pk1108,check1108⟩

private noncomputable def pk1109 : Packet EdenMoment.prices 1109 Bundle0138.v5 :=
  witness% EdenMoment.prices 1109 Zone138.valid5 Bundle0138.v5
private theorem check1109 : test 1109 Bundle0138.v5 (EdenMoment.prices 1109) pk1109.result = true := by decide +kernel
theorem ok1109 : Done EdenMoment.prices 1109 := ⟨Bundle0138.v5,pk1109,check1109⟩

private noncomputable def pk1110 : Packet EdenMoment.prices 1110 Bundle0138.v6 :=
  witness% EdenMoment.prices 1110 Zone138.valid6 Bundle0138.v6
private theorem check1110 : test 1110 Bundle0138.v6 (EdenMoment.prices 1110) pk1110.result = true := by decide +kernel
theorem ok1110 : Done EdenMoment.prices 1110 := ⟨Bundle0138.v6,pk1110,check1110⟩

private noncomputable def pk1111 : Packet EdenMoment.prices 1111 Bundle0138.v7 :=
  witness% EdenMoment.prices 1111 Zone138.valid7 Bundle0138.v7
private theorem check1111 : test 1111 Bundle0138.v7 (EdenMoment.prices 1111) pk1111.result = true := by decide +kernel
theorem ok1111 : Done EdenMoment.prices 1111 := ⟨Bundle0138.v7,pk1111,check1111⟩
theorem ready : Complete prices 1108 1112 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1108) (EdenMoment.single ok1109)) (EdenMoment.merge (EdenMoment.single ok1110) (EdenMoment.single ok1111)))
end TiltSeg0277
#print axioms TiltSeg0277.ready
