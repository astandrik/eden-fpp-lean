import TiltDB
import TiltImport
import Zone0360
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0721

private noncomputable def pk2884 : Packet EdenMoment.prices 2884 Bundle0360.v4 :=
  witness% EdenMoment.prices 2884 Zone360.valid4 Bundle0360.v4
private theorem check2884 : test 2884 Bundle0360.v4 (EdenMoment.prices 2884) pk2884.result = true := by decide +kernel
theorem ok2884 : Done EdenMoment.prices 2884 := ⟨Bundle0360.v4,pk2884,check2884⟩

private noncomputable def pk2885 : Packet EdenMoment.prices 2885 Bundle0360.v5 :=
  witness% EdenMoment.prices 2885 Zone360.valid5 Bundle0360.v5
private theorem check2885 : test 2885 Bundle0360.v5 (EdenMoment.prices 2885) pk2885.result = true := by decide +kernel
theorem ok2885 : Done EdenMoment.prices 2885 := ⟨Bundle0360.v5,pk2885,check2885⟩

private noncomputable def pk2886 : Packet EdenMoment.prices 2886 Bundle0360.v6 :=
  witness% EdenMoment.prices 2886 Zone360.valid6 Bundle0360.v6
private theorem check2886 : test 2886 Bundle0360.v6 (EdenMoment.prices 2886) pk2886.result = true := by decide +kernel
theorem ok2886 : Done EdenMoment.prices 2886 := ⟨Bundle0360.v6,pk2886,check2886⟩

private noncomputable def pk2887 : Packet EdenMoment.prices 2887 Bundle0360.v7 :=
  witness% EdenMoment.prices 2887 Zone360.valid7 Bundle0360.v7
private theorem check2887 : test 2887 Bundle0360.v7 (EdenMoment.prices 2887) pk2887.result = true := by decide +kernel
theorem ok2887 : Done EdenMoment.prices 2887 := ⟨Bundle0360.v7,pk2887,check2887⟩
theorem ready : Complete prices 2884 2888 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2884) (EdenMoment.single ok2885)) (EdenMoment.merge (EdenMoment.single ok2886) (EdenMoment.single ok2887)))
end TiltSeg0721
#print axioms TiltSeg0721.ready
