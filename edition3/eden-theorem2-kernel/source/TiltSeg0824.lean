import TiltDB
import TiltImport
import Zone0412
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0824

private noncomputable def pk3296 : Packet EdenMoment.prices 3296 Bundle0412.v0 :=
  witness% EdenMoment.prices 3296 Zone412.valid0 Bundle0412.v0
private theorem check3296 : test 3296 Bundle0412.v0 (EdenMoment.prices 3296) pk3296.result = true := by decide +kernel
theorem ok3296 : Done EdenMoment.prices 3296 := ⟨Bundle0412.v0,pk3296,check3296⟩

private noncomputable def pk3297 : Packet EdenMoment.prices 3297 Bundle0412.v1 :=
  witness% EdenMoment.prices 3297 Zone412.valid1 Bundle0412.v1
private theorem check3297 : test 3297 Bundle0412.v1 (EdenMoment.prices 3297) pk3297.result = true := by decide +kernel
theorem ok3297 : Done EdenMoment.prices 3297 := ⟨Bundle0412.v1,pk3297,check3297⟩

private noncomputable def pk3298 : Packet EdenMoment.prices 3298 Bundle0412.v2 :=
  witness% EdenMoment.prices 3298 Zone412.valid2 Bundle0412.v2
private theorem check3298 : test 3298 Bundle0412.v2 (EdenMoment.prices 3298) pk3298.result = true := by decide +kernel
theorem ok3298 : Done EdenMoment.prices 3298 := ⟨Bundle0412.v2,pk3298,check3298⟩

private noncomputable def pk3299 : Packet EdenMoment.prices 3299 Bundle0412.v3 :=
  witness% EdenMoment.prices 3299 Zone412.valid3 Bundle0412.v3
private theorem check3299 : test 3299 Bundle0412.v3 (EdenMoment.prices 3299) pk3299.result = true := by decide +kernel
theorem ok3299 : Done EdenMoment.prices 3299 := ⟨Bundle0412.v3,pk3299,check3299⟩
theorem ready : Complete prices 3296 3300 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3296) (EdenMoment.single ok3297)) (EdenMoment.merge (EdenMoment.single ok3298) (EdenMoment.single ok3299)))
end TiltSeg0824
#print axioms TiltSeg0824.ready
