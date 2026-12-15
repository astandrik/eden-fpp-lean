import TiltDB
import TiltImport
import Zone0333
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0666

private noncomputable def pk2664 : Packet EdenMoment.prices 2664 Bundle0333.v0 :=
  witness% EdenMoment.prices 2664 Zone333.valid0 Bundle0333.v0
private theorem check2664 : test 2664 Bundle0333.v0 (EdenMoment.prices 2664) pk2664.result = true := by decide +kernel
theorem ok2664 : Done EdenMoment.prices 2664 := ⟨Bundle0333.v0,pk2664,check2664⟩

private noncomputable def pk2665 : Packet EdenMoment.prices 2665 Bundle0333.v1 :=
  witness% EdenMoment.prices 2665 Zone333.valid1 Bundle0333.v1
private theorem check2665 : test 2665 Bundle0333.v1 (EdenMoment.prices 2665) pk2665.result = true := by decide +kernel
theorem ok2665 : Done EdenMoment.prices 2665 := ⟨Bundle0333.v1,pk2665,check2665⟩

private noncomputable def pk2666 : Packet EdenMoment.prices 2666 Bundle0333.v2 :=
  witness% EdenMoment.prices 2666 Zone333.valid2 Bundle0333.v2
private theorem check2666 : test 2666 Bundle0333.v2 (EdenMoment.prices 2666) pk2666.result = true := by decide +kernel
theorem ok2666 : Done EdenMoment.prices 2666 := ⟨Bundle0333.v2,pk2666,check2666⟩

private noncomputable def pk2667 : Packet EdenMoment.prices 2667 Bundle0333.v3 :=
  witness% EdenMoment.prices 2667 Zone333.valid3 Bundle0333.v3
private theorem check2667 : test 2667 Bundle0333.v3 (EdenMoment.prices 2667) pk2667.result = true := by decide +kernel
theorem ok2667 : Done EdenMoment.prices 2667 := ⟨Bundle0333.v3,pk2667,check2667⟩
theorem ready : Complete prices 2664 2668 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2664) (EdenMoment.single ok2665)) (EdenMoment.merge (EdenMoment.single ok2666) (EdenMoment.single ok2667)))
end TiltSeg0666
#print axioms TiltSeg0666.ready
