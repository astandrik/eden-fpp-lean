import TiltDB
import TiltImport
import Zone0027
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0055

private noncomputable def pk220 : Packet EdenMoment.prices 220 Bundle0027.v4 :=
  witness% EdenMoment.prices 220 Zone27.valid4 Bundle0027.v4
private theorem check220 : test 220 Bundle0027.v4 (EdenMoment.prices 220) pk220.result = true := by decide +kernel
theorem ok220 : Done EdenMoment.prices 220 := ⟨Bundle0027.v4,pk220,check220⟩

private noncomputable def pk221 : Packet EdenMoment.prices 221 Bundle0027.v5 :=
  witness% EdenMoment.prices 221 Zone27.valid5 Bundle0027.v5
private theorem check221 : test 221 Bundle0027.v5 (EdenMoment.prices 221) pk221.result = true := by decide +kernel
theorem ok221 : Done EdenMoment.prices 221 := ⟨Bundle0027.v5,pk221,check221⟩

private noncomputable def pk222 : Packet EdenMoment.prices 222 Bundle0027.v6 :=
  witness% EdenMoment.prices 222 Zone27.valid6 Bundle0027.v6
private theorem check222 : test 222 Bundle0027.v6 (EdenMoment.prices 222) pk222.result = true := by decide +kernel
theorem ok222 : Done EdenMoment.prices 222 := ⟨Bundle0027.v6,pk222,check222⟩

private noncomputable def pk223 : Packet EdenMoment.prices 223 Bundle0027.v7 :=
  witness% EdenMoment.prices 223 Zone27.valid7 Bundle0027.v7
private theorem check223 : test 223 Bundle0027.v7 (EdenMoment.prices 223) pk223.result = true := by decide +kernel
theorem ok223 : Done EdenMoment.prices 223 := ⟨Bundle0027.v7,pk223,check223⟩
theorem ready : Complete prices 220 224 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok220) (EdenMoment.single ok221)) (EdenMoment.merge (EdenMoment.single ok222) (EdenMoment.single ok223)))
end TiltSeg0055
#print axioms TiltSeg0055.ready
