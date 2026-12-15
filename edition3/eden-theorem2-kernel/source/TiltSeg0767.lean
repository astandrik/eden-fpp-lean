import TiltDB
import TiltImport
import Zone0383
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0767

private noncomputable def pk3068 : Packet EdenMoment.prices 3068 Bundle0383.v4 :=
  witness% EdenMoment.prices 3068 Zone383.valid4 Bundle0383.v4
private theorem check3068 : test 3068 Bundle0383.v4 (EdenMoment.prices 3068) pk3068.result = true := by decide +kernel
theorem ok3068 : Done EdenMoment.prices 3068 := ⟨Bundle0383.v4,pk3068,check3068⟩

private noncomputable def pk3069 : Packet EdenMoment.prices 3069 Bundle0383.v5 :=
  witness% EdenMoment.prices 3069 Zone383.valid5 Bundle0383.v5
private theorem check3069 : test 3069 Bundle0383.v5 (EdenMoment.prices 3069) pk3069.result = true := by decide +kernel
theorem ok3069 : Done EdenMoment.prices 3069 := ⟨Bundle0383.v5,pk3069,check3069⟩

private noncomputable def pk3070 : Packet EdenMoment.prices 3070 Bundle0383.v6 :=
  witness% EdenMoment.prices 3070 Zone383.valid6 Bundle0383.v6
private theorem check3070 : test 3070 Bundle0383.v6 (EdenMoment.prices 3070) pk3070.result = true := by decide +kernel
theorem ok3070 : Done EdenMoment.prices 3070 := ⟨Bundle0383.v6,pk3070,check3070⟩

private noncomputable def pk3071 : Packet EdenMoment.prices 3071 Bundle0383.v7 :=
  witness% EdenMoment.prices 3071 Zone383.valid7 Bundle0383.v7
private theorem check3071 : test 3071 Bundle0383.v7 (EdenMoment.prices 3071) pk3071.result = true := by decide +kernel
theorem ok3071 : Done EdenMoment.prices 3071 := ⟨Bundle0383.v7,pk3071,check3071⟩
theorem ready : Complete prices 3068 3072 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3068) (EdenMoment.single ok3069)) (EdenMoment.merge (EdenMoment.single ok3070) (EdenMoment.single ok3071)))
end TiltSeg0767
#print axioms TiltSeg0767.ready
