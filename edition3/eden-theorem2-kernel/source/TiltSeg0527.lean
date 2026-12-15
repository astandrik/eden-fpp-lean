import TiltDB
import TiltImport
import Zone0263
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0527

private noncomputable def pk2108 : Packet EdenMoment.prices 2108 Bundle0263.v4 :=
  witness% EdenMoment.prices 2108 Zone263.valid4 Bundle0263.v4
private theorem check2108 : test 2108 Bundle0263.v4 (EdenMoment.prices 2108) pk2108.result = true := by decide +kernel
theorem ok2108 : Done EdenMoment.prices 2108 := ⟨Bundle0263.v4,pk2108,check2108⟩

private noncomputable def pk2109 : Packet EdenMoment.prices 2109 Bundle0263.v5 :=
  witness% EdenMoment.prices 2109 Zone263.valid5 Bundle0263.v5
private theorem check2109 : test 2109 Bundle0263.v5 (EdenMoment.prices 2109) pk2109.result = true := by decide +kernel
theorem ok2109 : Done EdenMoment.prices 2109 := ⟨Bundle0263.v5,pk2109,check2109⟩

private noncomputable def pk2110 : Packet EdenMoment.prices 2110 Bundle0263.v6 :=
  witness% EdenMoment.prices 2110 Zone263.valid6 Bundle0263.v6
private theorem check2110 : test 2110 Bundle0263.v6 (EdenMoment.prices 2110) pk2110.result = true := by decide +kernel
theorem ok2110 : Done EdenMoment.prices 2110 := ⟨Bundle0263.v6,pk2110,check2110⟩

private noncomputable def pk2111 : Packet EdenMoment.prices 2111 Bundle0263.v7 :=
  witness% EdenMoment.prices 2111 Zone263.valid7 Bundle0263.v7
private theorem check2111 : test 2111 Bundle0263.v7 (EdenMoment.prices 2111) pk2111.result = true := by decide +kernel
theorem ok2111 : Done EdenMoment.prices 2111 := ⟨Bundle0263.v7,pk2111,check2111⟩
theorem ready : Complete prices 2108 2112 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2108) (EdenMoment.single ok2109)) (EdenMoment.merge (EdenMoment.single ok2110) (EdenMoment.single ok2111)))
end TiltSeg0527
#print axioms TiltSeg0527.ready
