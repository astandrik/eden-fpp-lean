import TiltDB
import TiltImport
import Zone0402
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0805

private noncomputable def pk3220 : Packet EdenMoment.prices 3220 Bundle0402.v4 :=
  witness% EdenMoment.prices 3220 Zone402.valid4 Bundle0402.v4
private theorem check3220 : test 3220 Bundle0402.v4 (EdenMoment.prices 3220) pk3220.result = true := by decide +kernel
theorem ok3220 : Done EdenMoment.prices 3220 := ⟨Bundle0402.v4,pk3220,check3220⟩

private noncomputable def pk3221 : Packet EdenMoment.prices 3221 Bundle0402.v5 :=
  witness% EdenMoment.prices 3221 Zone402.valid5 Bundle0402.v5
private theorem check3221 : test 3221 Bundle0402.v5 (EdenMoment.prices 3221) pk3221.result = true := by decide +kernel
theorem ok3221 : Done EdenMoment.prices 3221 := ⟨Bundle0402.v5,pk3221,check3221⟩

private noncomputable def pk3222 : Packet EdenMoment.prices 3222 Bundle0402.v6 :=
  witness% EdenMoment.prices 3222 Zone402.valid6 Bundle0402.v6
private theorem check3222 : test 3222 Bundle0402.v6 (EdenMoment.prices 3222) pk3222.result = true := by decide +kernel
theorem ok3222 : Done EdenMoment.prices 3222 := ⟨Bundle0402.v6,pk3222,check3222⟩

private noncomputable def pk3223 : Packet EdenMoment.prices 3223 Bundle0402.v7 :=
  witness% EdenMoment.prices 3223 Zone402.valid7 Bundle0402.v7
private theorem check3223 : test 3223 Bundle0402.v7 (EdenMoment.prices 3223) pk3223.result = true := by decide +kernel
theorem ok3223 : Done EdenMoment.prices 3223 := ⟨Bundle0402.v7,pk3223,check3223⟩
theorem ready : Complete prices 3220 3224 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3220) (EdenMoment.single ok3221)) (EdenMoment.merge (EdenMoment.single ok3222) (EdenMoment.single ok3223)))
end TiltSeg0805
#print axioms TiltSeg0805.ready
