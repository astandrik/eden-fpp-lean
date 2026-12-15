import TiltDB
import TiltImport
import Zone0152
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0305

private noncomputable def pk1220 : Packet EdenMoment.prices 1220 Bundle0152.v4 :=
  witness% EdenMoment.prices 1220 Zone152.valid4 Bundle0152.v4
private theorem check1220 : test 1220 Bundle0152.v4 (EdenMoment.prices 1220) pk1220.result = true := by decide +kernel
theorem ok1220 : Done EdenMoment.prices 1220 := ⟨Bundle0152.v4,pk1220,check1220⟩

private noncomputable def pk1221 : Packet EdenMoment.prices 1221 Bundle0152.v5 :=
  witness% EdenMoment.prices 1221 Zone152.valid5 Bundle0152.v5
private theorem check1221 : test 1221 Bundle0152.v5 (EdenMoment.prices 1221) pk1221.result = true := by decide +kernel
theorem ok1221 : Done EdenMoment.prices 1221 := ⟨Bundle0152.v5,pk1221,check1221⟩

private noncomputable def pk1222 : Packet EdenMoment.prices 1222 Bundle0152.v6 :=
  witness% EdenMoment.prices 1222 Zone152.valid6 Bundle0152.v6
private theorem check1222 : test 1222 Bundle0152.v6 (EdenMoment.prices 1222) pk1222.result = true := by decide +kernel
theorem ok1222 : Done EdenMoment.prices 1222 := ⟨Bundle0152.v6,pk1222,check1222⟩

private noncomputable def pk1223 : Packet EdenMoment.prices 1223 Bundle0152.v7 :=
  witness% EdenMoment.prices 1223 Zone152.valid7 Bundle0152.v7
private theorem check1223 : test 1223 Bundle0152.v7 (EdenMoment.prices 1223) pk1223.result = true := by decide +kernel
theorem ok1223 : Done EdenMoment.prices 1223 := ⟨Bundle0152.v7,pk1223,check1223⟩
theorem ready : Complete prices 1220 1224 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1220) (EdenMoment.single ok1221)) (EdenMoment.merge (EdenMoment.single ok1222) (EdenMoment.single ok1223)))
end TiltSeg0305
#print axioms TiltSeg0305.ready
