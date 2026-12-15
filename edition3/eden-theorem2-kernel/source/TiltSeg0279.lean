import TiltDB
import TiltImport
import Zone0139
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0279

private noncomputable def pk1116 : Packet EdenMoment.prices 1116 Bundle0139.v4 :=
  witness% EdenMoment.prices 1116 Zone139.valid4 Bundle0139.v4
private theorem check1116 : test 1116 Bundle0139.v4 (EdenMoment.prices 1116) pk1116.result = true := by decide +kernel
theorem ok1116 : Done EdenMoment.prices 1116 := ⟨Bundle0139.v4,pk1116,check1116⟩

private noncomputable def pk1117 : Packet EdenMoment.prices 1117 Bundle0139.v5 :=
  witness% EdenMoment.prices 1117 Zone139.valid5 Bundle0139.v5
private theorem check1117 : test 1117 Bundle0139.v5 (EdenMoment.prices 1117) pk1117.result = true := by decide +kernel
theorem ok1117 : Done EdenMoment.prices 1117 := ⟨Bundle0139.v5,pk1117,check1117⟩

private noncomputable def pk1118 : Packet EdenMoment.prices 1118 Bundle0139.v6 :=
  witness% EdenMoment.prices 1118 Zone139.valid6 Bundle0139.v6
private theorem check1118 : test 1118 Bundle0139.v6 (EdenMoment.prices 1118) pk1118.result = true := by decide +kernel
theorem ok1118 : Done EdenMoment.prices 1118 := ⟨Bundle0139.v6,pk1118,check1118⟩

private noncomputable def pk1119 : Packet EdenMoment.prices 1119 Bundle0139.v7 :=
  witness% EdenMoment.prices 1119 Zone139.valid7 Bundle0139.v7
private theorem check1119 : test 1119 Bundle0139.v7 (EdenMoment.prices 1119) pk1119.result = true := by decide +kernel
theorem ok1119 : Done EdenMoment.prices 1119 := ⟨Bundle0139.v7,pk1119,check1119⟩
theorem ready : Complete prices 1116 1120 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1116) (EdenMoment.single ok1117)) (EdenMoment.merge (EdenMoment.single ok1118) (EdenMoment.single ok1119)))
end TiltSeg0279
#print axioms TiltSeg0279.ready
