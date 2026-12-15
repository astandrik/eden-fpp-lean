import TiltDB
import TiltImport
import Zone0527
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1055

private noncomputable def pk4220 : Packet EdenMoment.prices 4220 Bundle0527.v4 :=
  witness% EdenMoment.prices 4220 Zone527.valid4 Bundle0527.v4
private theorem check4220 : test 4220 Bundle0527.v4 (EdenMoment.prices 4220) pk4220.result = true := by decide +kernel
theorem ok4220 : Done EdenMoment.prices 4220 := ⟨Bundle0527.v4,pk4220,check4220⟩

private noncomputable def pk4221 : Packet EdenMoment.prices 4221 Bundle0527.v5 :=
  witness% EdenMoment.prices 4221 Zone527.valid5 Bundle0527.v5
private theorem check4221 : test 4221 Bundle0527.v5 (EdenMoment.prices 4221) pk4221.result = true := by decide +kernel
theorem ok4221 : Done EdenMoment.prices 4221 := ⟨Bundle0527.v5,pk4221,check4221⟩

private noncomputable def pk4222 : Packet EdenMoment.prices 4222 Bundle0527.v6 :=
  witness% EdenMoment.prices 4222 Zone527.valid6 Bundle0527.v6
private theorem check4222 : test 4222 Bundle0527.v6 (EdenMoment.prices 4222) pk4222.result = true := by decide +kernel
theorem ok4222 : Done EdenMoment.prices 4222 := ⟨Bundle0527.v6,pk4222,check4222⟩

private noncomputable def pk4223 : Packet EdenMoment.prices 4223 Bundle0527.v7 :=
  witness% EdenMoment.prices 4223 Zone527.valid7 Bundle0527.v7
private theorem check4223 : test 4223 Bundle0527.v7 (EdenMoment.prices 4223) pk4223.result = true := by decide +kernel
theorem ok4223 : Done EdenMoment.prices 4223 := ⟨Bundle0527.v7,pk4223,check4223⟩
theorem ready : Complete prices 4220 4224 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4220) (EdenMoment.single ok4221)) (EdenMoment.merge (EdenMoment.single ok4222) (EdenMoment.single ok4223)))
end TiltSeg1055
#print axioms TiltSeg1055.ready
