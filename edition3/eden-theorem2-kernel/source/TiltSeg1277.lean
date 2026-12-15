import TiltDB
import TiltImport
import Zone0638
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1277

private noncomputable def pk5108 : Packet EdenMoment.prices 5108 Bundle0638.v4 :=
  witness% EdenMoment.prices 5108 Zone638.valid4 Bundle0638.v4
private theorem check5108 : test 5108 Bundle0638.v4 (EdenMoment.prices 5108) pk5108.result = true := by decide +kernel
theorem ok5108 : Done EdenMoment.prices 5108 := ⟨Bundle0638.v4,pk5108,check5108⟩

private noncomputable def pk5109 : Packet EdenMoment.prices 5109 Bundle0638.v5 :=
  witness% EdenMoment.prices 5109 Zone638.valid5 Bundle0638.v5
private theorem check5109 : test 5109 Bundle0638.v5 (EdenMoment.prices 5109) pk5109.result = true := by decide +kernel
theorem ok5109 : Done EdenMoment.prices 5109 := ⟨Bundle0638.v5,pk5109,check5109⟩

private noncomputable def pk5110 : Packet EdenMoment.prices 5110 Bundle0638.v6 :=
  witness% EdenMoment.prices 5110 Zone638.valid6 Bundle0638.v6
private theorem check5110 : test 5110 Bundle0638.v6 (EdenMoment.prices 5110) pk5110.result = true := by decide +kernel
theorem ok5110 : Done EdenMoment.prices 5110 := ⟨Bundle0638.v6,pk5110,check5110⟩

private noncomputable def pk5111 : Packet EdenMoment.prices 5111 Bundle0638.v7 :=
  witness% EdenMoment.prices 5111 Zone638.valid7 Bundle0638.v7
private theorem check5111 : test 5111 Bundle0638.v7 (EdenMoment.prices 5111) pk5111.result = true := by decide +kernel
theorem ok5111 : Done EdenMoment.prices 5111 := ⟨Bundle0638.v7,pk5111,check5111⟩
theorem ready : Complete prices 5108 5112 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5108) (EdenMoment.single ok5109)) (EdenMoment.merge (EdenMoment.single ok5110) (EdenMoment.single ok5111)))
end TiltSeg1277
#print axioms TiltSeg1277.ready
