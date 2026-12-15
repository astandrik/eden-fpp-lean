import TiltDB
import TiltImport
import Zone0401
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0803

private noncomputable def pk3212 : Packet EdenMoment.prices 3212 Bundle0401.v4 :=
  witness% EdenMoment.prices 3212 Zone401.valid4 Bundle0401.v4
private theorem check3212 : test 3212 Bundle0401.v4 (EdenMoment.prices 3212) pk3212.result = true := by decide +kernel
theorem ok3212 : Done EdenMoment.prices 3212 := ⟨Bundle0401.v4,pk3212,check3212⟩

private noncomputable def pk3213 : Packet EdenMoment.prices 3213 Bundle0401.v5 :=
  witness% EdenMoment.prices 3213 Zone401.valid5 Bundle0401.v5
private theorem check3213 : test 3213 Bundle0401.v5 (EdenMoment.prices 3213) pk3213.result = true := by decide +kernel
theorem ok3213 : Done EdenMoment.prices 3213 := ⟨Bundle0401.v5,pk3213,check3213⟩

private noncomputable def pk3214 : Packet EdenMoment.prices 3214 Bundle0401.v6 :=
  witness% EdenMoment.prices 3214 Zone401.valid6 Bundle0401.v6
private theorem check3214 : test 3214 Bundle0401.v6 (EdenMoment.prices 3214) pk3214.result = true := by decide +kernel
theorem ok3214 : Done EdenMoment.prices 3214 := ⟨Bundle0401.v6,pk3214,check3214⟩

private noncomputable def pk3215 : Packet EdenMoment.prices 3215 Bundle0401.v7 :=
  witness% EdenMoment.prices 3215 Zone401.valid7 Bundle0401.v7
private theorem check3215 : test 3215 Bundle0401.v7 (EdenMoment.prices 3215) pk3215.result = true := by decide +kernel
theorem ok3215 : Done EdenMoment.prices 3215 := ⟨Bundle0401.v7,pk3215,check3215⟩
theorem ready : Complete prices 3212 3216 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3212) (EdenMoment.single ok3213)) (EdenMoment.merge (EdenMoment.single ok3214) (EdenMoment.single ok3215)))
end TiltSeg0803
#print axioms TiltSeg0803.ready
