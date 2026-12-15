import TiltDB
import TiltImport
import Zone0059
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0118

private noncomputable def pk472 : Packet EdenMoment.prices 472 Bundle0059.v0 :=
  witness% EdenMoment.prices 472 Zone59.valid0 Bundle0059.v0
private theorem check472 : test 472 Bundle0059.v0 (EdenMoment.prices 472) pk472.result = true := by decide +kernel
theorem ok472 : Done EdenMoment.prices 472 := ⟨Bundle0059.v0,pk472,check472⟩

private noncomputable def pk473 : Packet EdenMoment.prices 473 Bundle0059.v1 :=
  witness% EdenMoment.prices 473 Zone59.valid1 Bundle0059.v1
private theorem check473 : test 473 Bundle0059.v1 (EdenMoment.prices 473) pk473.result = true := by decide +kernel
theorem ok473 : Done EdenMoment.prices 473 := ⟨Bundle0059.v1,pk473,check473⟩

private noncomputable def pk474 : Packet EdenMoment.prices 474 Bundle0059.v2 :=
  witness% EdenMoment.prices 474 Zone59.valid2 Bundle0059.v2
private theorem check474 : test 474 Bundle0059.v2 (EdenMoment.prices 474) pk474.result = true := by decide +kernel
theorem ok474 : Done EdenMoment.prices 474 := ⟨Bundle0059.v2,pk474,check474⟩

private noncomputable def pk475 : Packet EdenMoment.prices 475 Bundle0059.v3 :=
  witness% EdenMoment.prices 475 Zone59.valid3 Bundle0059.v3
private theorem check475 : test 475 Bundle0059.v3 (EdenMoment.prices 475) pk475.result = true := by decide +kernel
theorem ok475 : Done EdenMoment.prices 475 := ⟨Bundle0059.v3,pk475,check475⟩
theorem ready : Complete prices 472 476 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok472) (EdenMoment.single ok473)) (EdenMoment.merge (EdenMoment.single ok474) (EdenMoment.single ok475)))
end TiltSeg0118
#print axioms TiltSeg0118.ready
