import TiltDB
import TiltImport
import Zone0763
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1527

private noncomputable def pk6108 : Packet EdenMoment.prices 6108 Bundle0763.v4 :=
  witness% EdenMoment.prices 6108 Zone763.valid4 Bundle0763.v4
private theorem check6108 : test 6108 Bundle0763.v4 (EdenMoment.prices 6108) pk6108.result = true := by decide +kernel
theorem ok6108 : Done EdenMoment.prices 6108 := ⟨Bundle0763.v4,pk6108,check6108⟩

private noncomputable def pk6109 : Packet EdenMoment.prices 6109 Bundle0763.v5 :=
  witness% EdenMoment.prices 6109 Zone763.valid5 Bundle0763.v5
private theorem check6109 : test 6109 Bundle0763.v5 (EdenMoment.prices 6109) pk6109.result = true := by decide +kernel
theorem ok6109 : Done EdenMoment.prices 6109 := ⟨Bundle0763.v5,pk6109,check6109⟩

private noncomputable def pk6110 : Packet EdenMoment.prices 6110 Bundle0763.v6 :=
  witness% EdenMoment.prices 6110 Zone763.valid6 Bundle0763.v6
private theorem check6110 : test 6110 Bundle0763.v6 (EdenMoment.prices 6110) pk6110.result = true := by decide +kernel
theorem ok6110 : Done EdenMoment.prices 6110 := ⟨Bundle0763.v6,pk6110,check6110⟩

private noncomputable def pk6111 : Packet EdenMoment.prices 6111 Bundle0763.v7 :=
  witness% EdenMoment.prices 6111 Zone763.valid7 Bundle0763.v7
private theorem check6111 : test 6111 Bundle0763.v7 (EdenMoment.prices 6111) pk6111.result = true := by decide +kernel
theorem ok6111 : Done EdenMoment.prices 6111 := ⟨Bundle0763.v7,pk6111,check6111⟩
theorem ready : Complete prices 6108 6112 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6108) (EdenMoment.single ok6109)) (EdenMoment.merge (EdenMoment.single ok6110) (EdenMoment.single ok6111)))
end TiltSeg1527
#print axioms TiltSeg1527.ready
