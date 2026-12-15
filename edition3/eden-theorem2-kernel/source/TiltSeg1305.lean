import TiltDB
import TiltImport
import Zone0652
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1305

private noncomputable def pk5220 : Packet EdenMoment.prices 5220 Bundle0652.v4 :=
  witness% EdenMoment.prices 5220 Zone652.valid4 Bundle0652.v4
private theorem check5220 : test 5220 Bundle0652.v4 (EdenMoment.prices 5220) pk5220.result = true := by decide +kernel
theorem ok5220 : Done EdenMoment.prices 5220 := ⟨Bundle0652.v4,pk5220,check5220⟩

private noncomputable def pk5221 : Packet EdenMoment.prices 5221 Bundle0652.v5 :=
  witness% EdenMoment.prices 5221 Zone652.valid5 Bundle0652.v5
private theorem check5221 : test 5221 Bundle0652.v5 (EdenMoment.prices 5221) pk5221.result = true := by decide +kernel
theorem ok5221 : Done EdenMoment.prices 5221 := ⟨Bundle0652.v5,pk5221,check5221⟩

private noncomputable def pk5222 : Packet EdenMoment.prices 5222 Bundle0652.v6 :=
  witness% EdenMoment.prices 5222 Zone652.valid6 Bundle0652.v6
private theorem check5222 : test 5222 Bundle0652.v6 (EdenMoment.prices 5222) pk5222.result = true := by decide +kernel
theorem ok5222 : Done EdenMoment.prices 5222 := ⟨Bundle0652.v6,pk5222,check5222⟩

private noncomputable def pk5223 : Packet EdenMoment.prices 5223 Bundle0652.v7 :=
  witness% EdenMoment.prices 5223 Zone652.valid7 Bundle0652.v7
private theorem check5223 : test 5223 Bundle0652.v7 (EdenMoment.prices 5223) pk5223.result = true := by decide +kernel
theorem ok5223 : Done EdenMoment.prices 5223 := ⟨Bundle0652.v7,pk5223,check5223⟩
theorem ready : Complete prices 5220 5224 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5220) (EdenMoment.single ok5221)) (EdenMoment.merge (EdenMoment.single ok5222) (EdenMoment.single ok5223)))
end TiltSeg1305
#print axioms TiltSeg1305.ready
