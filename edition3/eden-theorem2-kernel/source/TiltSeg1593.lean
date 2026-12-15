import TiltDB
import TiltImport
import Zone0796
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1593

private noncomputable def pk6372 : Packet EdenMoment.prices 6372 Bundle0796.v4 :=
  witness% EdenMoment.prices 6372 Zone796.valid4 Bundle0796.v4
private theorem check6372 : test 6372 Bundle0796.v4 (EdenMoment.prices 6372) pk6372.result = true := by decide +kernel
theorem ok6372 : Done EdenMoment.prices 6372 := ⟨Bundle0796.v4,pk6372,check6372⟩

private noncomputable def pk6373 : Packet EdenMoment.prices 6373 Bundle0796.v5 :=
  witness% EdenMoment.prices 6373 Zone796.valid5 Bundle0796.v5
private theorem check6373 : test 6373 Bundle0796.v5 (EdenMoment.prices 6373) pk6373.result = true := by decide +kernel
theorem ok6373 : Done EdenMoment.prices 6373 := ⟨Bundle0796.v5,pk6373,check6373⟩

private noncomputable def pk6374 : Packet EdenMoment.prices 6374 Bundle0796.v6 :=
  witness% EdenMoment.prices 6374 Zone796.valid6 Bundle0796.v6
private theorem check6374 : test 6374 Bundle0796.v6 (EdenMoment.prices 6374) pk6374.result = true := by decide +kernel
theorem ok6374 : Done EdenMoment.prices 6374 := ⟨Bundle0796.v6,pk6374,check6374⟩

private noncomputable def pk6375 : Packet EdenMoment.prices 6375 Bundle0796.v7 :=
  witness% EdenMoment.prices 6375 Zone796.valid7 Bundle0796.v7
private theorem check6375 : test 6375 Bundle0796.v7 (EdenMoment.prices 6375) pk6375.result = true := by decide +kernel
theorem ok6375 : Done EdenMoment.prices 6375 := ⟨Bundle0796.v7,pk6375,check6375⟩
theorem ready : Complete prices 6372 6376 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6372) (EdenMoment.single ok6373)) (EdenMoment.merge (EdenMoment.single ok6374) (EdenMoment.single ok6375)))
end TiltSeg1593
#print axioms TiltSeg1593.ready
