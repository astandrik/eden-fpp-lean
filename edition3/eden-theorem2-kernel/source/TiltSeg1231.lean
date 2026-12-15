import TiltDB
import TiltImport
import Zone0615
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1231

private noncomputable def pk4924 : Packet EdenMoment.prices 4924 Bundle0615.v4 :=
  witness% EdenMoment.prices 4924 Zone615.valid4 Bundle0615.v4
private theorem check4924 : test 4924 Bundle0615.v4 (EdenMoment.prices 4924) pk4924.result = true := by decide +kernel
theorem ok4924 : Done EdenMoment.prices 4924 := ⟨Bundle0615.v4,pk4924,check4924⟩

private noncomputable def pk4925 : Packet EdenMoment.prices 4925 Bundle0615.v5 :=
  witness% EdenMoment.prices 4925 Zone615.valid5 Bundle0615.v5
private theorem check4925 : test 4925 Bundle0615.v5 (EdenMoment.prices 4925) pk4925.result = true := by decide +kernel
theorem ok4925 : Done EdenMoment.prices 4925 := ⟨Bundle0615.v5,pk4925,check4925⟩

private noncomputable def pk4926 : Packet EdenMoment.prices 4926 Bundle0615.v6 :=
  witness% EdenMoment.prices 4926 Zone615.valid6 Bundle0615.v6
private theorem check4926 : test 4926 Bundle0615.v6 (EdenMoment.prices 4926) pk4926.result = true := by decide +kernel
theorem ok4926 : Done EdenMoment.prices 4926 := ⟨Bundle0615.v6,pk4926,check4926⟩

private noncomputable def pk4927 : Packet EdenMoment.prices 4927 Bundle0615.v7 :=
  witness% EdenMoment.prices 4927 Zone615.valid7 Bundle0615.v7
private theorem check4927 : test 4927 Bundle0615.v7 (EdenMoment.prices 4927) pk4927.result = true := by decide +kernel
theorem ok4927 : Done EdenMoment.prices 4927 := ⟨Bundle0615.v7,pk4927,check4927⟩
theorem ready : Complete prices 4924 4928 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4924) (EdenMoment.single ok4925)) (EdenMoment.merge (EdenMoment.single ok4926) (EdenMoment.single ok4927)))
end TiltSeg1231
#print axioms TiltSeg1231.ready
