import TiltDB
import TiltImport
import Zone0082
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0164

private noncomputable def pk656 : Packet EdenMoment.prices 656 Bundle0082.v0 :=
  witness% EdenMoment.prices 656 Zone82.valid0 Bundle0082.v0
private theorem check656 : test 656 Bundle0082.v0 (EdenMoment.prices 656) pk656.result = true := by decide +kernel
theorem ok656 : Done EdenMoment.prices 656 := ⟨Bundle0082.v0,pk656,check656⟩

private noncomputable def pk657 : Packet EdenMoment.prices 657 Bundle0082.v1 :=
  witness% EdenMoment.prices 657 Zone82.valid1 Bundle0082.v1
private theorem check657 : test 657 Bundle0082.v1 (EdenMoment.prices 657) pk657.result = true := by decide +kernel
theorem ok657 : Done EdenMoment.prices 657 := ⟨Bundle0082.v1,pk657,check657⟩

private noncomputable def pk658 : Packet EdenMoment.prices 658 Bundle0082.v2 :=
  witness% EdenMoment.prices 658 Zone82.valid2 Bundle0082.v2
private theorem check658 : test 658 Bundle0082.v2 (EdenMoment.prices 658) pk658.result = true := by decide +kernel
theorem ok658 : Done EdenMoment.prices 658 := ⟨Bundle0082.v2,pk658,check658⟩

private noncomputable def pk659 : Packet EdenMoment.prices 659 Bundle0082.v3 :=
  witness% EdenMoment.prices 659 Zone82.valid3 Bundle0082.v3
private theorem check659 : test 659 Bundle0082.v3 (EdenMoment.prices 659) pk659.result = true := by decide +kernel
theorem ok659 : Done EdenMoment.prices 659 := ⟨Bundle0082.v3,pk659,check659⟩
theorem ready : Complete prices 656 660 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok656) (EdenMoment.single ok657)) (EdenMoment.merge (EdenMoment.single ok658) (EdenMoment.single ok659)))
end TiltSeg0164
#print axioms TiltSeg0164.ready
