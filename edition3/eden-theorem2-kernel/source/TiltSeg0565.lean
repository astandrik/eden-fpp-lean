import TiltDB
import TiltImport
import Zone0282
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0565

private noncomputable def pk2260 : Packet EdenMoment.prices 2260 Bundle0282.v4 :=
  witness% EdenMoment.prices 2260 Zone282.valid4 Bundle0282.v4
private theorem check2260 : test 2260 Bundle0282.v4 (EdenMoment.prices 2260) pk2260.result = true := by decide +kernel
theorem ok2260 : Done EdenMoment.prices 2260 := ⟨Bundle0282.v4,pk2260,check2260⟩

private noncomputable def pk2261 : Packet EdenMoment.prices 2261 Bundle0282.v5 :=
  witness% EdenMoment.prices 2261 Zone282.valid5 Bundle0282.v5
private theorem check2261 : test 2261 Bundle0282.v5 (EdenMoment.prices 2261) pk2261.result = true := by decide +kernel
theorem ok2261 : Done EdenMoment.prices 2261 := ⟨Bundle0282.v5,pk2261,check2261⟩

private noncomputable def pk2262 : Packet EdenMoment.prices 2262 Bundle0282.v6 :=
  witness% EdenMoment.prices 2262 Zone282.valid6 Bundle0282.v6
private theorem check2262 : test 2262 Bundle0282.v6 (EdenMoment.prices 2262) pk2262.result = true := by decide +kernel
theorem ok2262 : Done EdenMoment.prices 2262 := ⟨Bundle0282.v6,pk2262,check2262⟩

private noncomputable def pk2263 : Packet EdenMoment.prices 2263 Bundle0282.v7 :=
  witness% EdenMoment.prices 2263 Zone282.valid7 Bundle0282.v7
private theorem check2263 : test 2263 Bundle0282.v7 (EdenMoment.prices 2263) pk2263.result = true := by decide +kernel
theorem ok2263 : Done EdenMoment.prices 2263 := ⟨Bundle0282.v7,pk2263,check2263⟩
theorem ready : Complete prices 2260 2264 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2260) (EdenMoment.single ok2261)) (EdenMoment.merge (EdenMoment.single ok2262) (EdenMoment.single ok2263)))
end TiltSeg0565
#print axioms TiltSeg0565.ready
