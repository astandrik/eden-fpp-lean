import TiltDB
import TiltImport
import Zone0042
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0085

private noncomputable def pk340 : Packet EdenMoment.prices 340 Bundle0042.v4 :=
  witness% EdenMoment.prices 340 Zone42.valid4 Bundle0042.v4
private theorem check340 : test 340 Bundle0042.v4 (EdenMoment.prices 340) pk340.result = true := by decide +kernel
theorem ok340 : Done EdenMoment.prices 340 := ⟨Bundle0042.v4,pk340,check340⟩

private noncomputable def pk341 : Packet EdenMoment.prices 341 Bundle0042.v5 :=
  witness% EdenMoment.prices 341 Zone42.valid5 Bundle0042.v5
private theorem check341 : test 341 Bundle0042.v5 (EdenMoment.prices 341) pk341.result = true := by decide +kernel
theorem ok341 : Done EdenMoment.prices 341 := ⟨Bundle0042.v5,pk341,check341⟩

private noncomputable def pk342 : Packet EdenMoment.prices 342 Bundle0042.v6 :=
  witness% EdenMoment.prices 342 Zone42.valid6 Bundle0042.v6
private theorem check342 : test 342 Bundle0042.v6 (EdenMoment.prices 342) pk342.result = true := by decide +kernel
theorem ok342 : Done EdenMoment.prices 342 := ⟨Bundle0042.v6,pk342,check342⟩

private noncomputable def pk343 : Packet EdenMoment.prices 343 Bundle0042.v7 :=
  witness% EdenMoment.prices 343 Zone42.valid7 Bundle0042.v7
private theorem check343 : test 343 Bundle0042.v7 (EdenMoment.prices 343) pk343.result = true := by decide +kernel
theorem ok343 : Done EdenMoment.prices 343 := ⟨Bundle0042.v7,pk343,check343⟩
theorem ready : Complete prices 340 344 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok340) (EdenMoment.single ok341)) (EdenMoment.merge (EdenMoment.single ok342) (EdenMoment.single ok343)))
end TiltSeg0085
#print axioms TiltSeg0085.ready
