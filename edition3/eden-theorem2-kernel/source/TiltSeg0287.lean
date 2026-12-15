import TiltDB
import TiltImport
import Zone0143
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0287

private noncomputable def pk1148 : Packet EdenMoment.prices 1148 Bundle0143.v4 :=
  witness% EdenMoment.prices 1148 Zone143.valid4 Bundle0143.v4
private theorem check1148 : test 1148 Bundle0143.v4 (EdenMoment.prices 1148) pk1148.result = true := by decide +kernel
theorem ok1148 : Done EdenMoment.prices 1148 := ⟨Bundle0143.v4,pk1148,check1148⟩

private noncomputable def pk1149 : Packet EdenMoment.prices 1149 Bundle0143.v5 :=
  witness% EdenMoment.prices 1149 Zone143.valid5 Bundle0143.v5
private theorem check1149 : test 1149 Bundle0143.v5 (EdenMoment.prices 1149) pk1149.result = true := by decide +kernel
theorem ok1149 : Done EdenMoment.prices 1149 := ⟨Bundle0143.v5,pk1149,check1149⟩

private noncomputable def pk1150 : Packet EdenMoment.prices 1150 Bundle0143.v6 :=
  witness% EdenMoment.prices 1150 Zone143.valid6 Bundle0143.v6
private theorem check1150 : test 1150 Bundle0143.v6 (EdenMoment.prices 1150) pk1150.result = true := by decide +kernel
theorem ok1150 : Done EdenMoment.prices 1150 := ⟨Bundle0143.v6,pk1150,check1150⟩

private noncomputable def pk1151 : Packet EdenMoment.prices 1151 Bundle0143.v7 :=
  witness% EdenMoment.prices 1151 Zone143.valid7 Bundle0143.v7
private theorem check1151 : test 1151 Bundle0143.v7 (EdenMoment.prices 1151) pk1151.result = true := by decide +kernel
theorem ok1151 : Done EdenMoment.prices 1151 := ⟨Bundle0143.v7,pk1151,check1151⟩
theorem ready : Complete prices 1148 1152 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1148) (EdenMoment.single ok1149)) (EdenMoment.merge (EdenMoment.single ok1150) (EdenMoment.single ok1151)))
end TiltSeg0287
#print axioms TiltSeg0287.ready
