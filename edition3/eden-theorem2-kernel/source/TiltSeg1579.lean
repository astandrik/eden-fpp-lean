import TiltDB
import TiltImport
import Zone0789
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1579

private noncomputable def pk6316 : Packet EdenMoment.prices 6316 Bundle0789.v4 :=
  witness% EdenMoment.prices 6316 Zone789.valid4 Bundle0789.v4
private theorem check6316 : test 6316 Bundle0789.v4 (EdenMoment.prices 6316) pk6316.result = true := by decide +kernel
theorem ok6316 : Done EdenMoment.prices 6316 := ⟨Bundle0789.v4,pk6316,check6316⟩

private noncomputable def pk6317 : Packet EdenMoment.prices 6317 Bundle0789.v5 :=
  witness% EdenMoment.prices 6317 Zone789.valid5 Bundle0789.v5
private theorem check6317 : test 6317 Bundle0789.v5 (EdenMoment.prices 6317) pk6317.result = true := by decide +kernel
theorem ok6317 : Done EdenMoment.prices 6317 := ⟨Bundle0789.v5,pk6317,check6317⟩

private noncomputable def pk6318 : Packet EdenMoment.prices 6318 Bundle0789.v6 :=
  witness% EdenMoment.prices 6318 Zone789.valid6 Bundle0789.v6
private theorem check6318 : test 6318 Bundle0789.v6 (EdenMoment.prices 6318) pk6318.result = true := by decide +kernel
theorem ok6318 : Done EdenMoment.prices 6318 := ⟨Bundle0789.v6,pk6318,check6318⟩

private noncomputable def pk6319 : Packet EdenMoment.prices 6319 Bundle0789.v7 :=
  witness% EdenMoment.prices 6319 Zone789.valid7 Bundle0789.v7
private theorem check6319 : test 6319 Bundle0789.v7 (EdenMoment.prices 6319) pk6319.result = true := by decide +kernel
theorem ok6319 : Done EdenMoment.prices 6319 := ⟨Bundle0789.v7,pk6319,check6319⟩
theorem ready : Complete prices 6316 6320 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6316) (EdenMoment.single ok6317)) (EdenMoment.merge (EdenMoment.single ok6318) (EdenMoment.single ok6319)))
end TiltSeg1579
#print axioms TiltSeg1579.ready
