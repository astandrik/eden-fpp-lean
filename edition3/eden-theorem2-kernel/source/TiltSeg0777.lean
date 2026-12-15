import TiltDB
import TiltImport
import Zone0388
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0777

private noncomputable def pk3108 : Packet EdenMoment.prices 3108 Bundle0388.v4 :=
  witness% EdenMoment.prices 3108 Zone388.valid4 Bundle0388.v4
private theorem check3108 : test 3108 Bundle0388.v4 (EdenMoment.prices 3108) pk3108.result = true := by decide +kernel
theorem ok3108 : Done EdenMoment.prices 3108 := ⟨Bundle0388.v4,pk3108,check3108⟩

private noncomputable def pk3109 : Packet EdenMoment.prices 3109 Bundle0388.v5 :=
  witness% EdenMoment.prices 3109 Zone388.valid5 Bundle0388.v5
private theorem check3109 : test 3109 Bundle0388.v5 (EdenMoment.prices 3109) pk3109.result = true := by decide +kernel
theorem ok3109 : Done EdenMoment.prices 3109 := ⟨Bundle0388.v5,pk3109,check3109⟩

private noncomputable def pk3110 : Packet EdenMoment.prices 3110 Bundle0388.v6 :=
  witness% EdenMoment.prices 3110 Zone388.valid6 Bundle0388.v6
private theorem check3110 : test 3110 Bundle0388.v6 (EdenMoment.prices 3110) pk3110.result = true := by decide +kernel
theorem ok3110 : Done EdenMoment.prices 3110 := ⟨Bundle0388.v6,pk3110,check3110⟩

private noncomputable def pk3111 : Packet EdenMoment.prices 3111 Bundle0388.v7 :=
  witness% EdenMoment.prices 3111 Zone388.valid7 Bundle0388.v7
private theorem check3111 : test 3111 Bundle0388.v7 (EdenMoment.prices 3111) pk3111.result = true := by decide +kernel
theorem ok3111 : Done EdenMoment.prices 3111 := ⟨Bundle0388.v7,pk3111,check3111⟩
theorem ready : Complete prices 3108 3112 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3108) (EdenMoment.single ok3109)) (EdenMoment.merge (EdenMoment.single ok3110) (EdenMoment.single ok3111)))
end TiltSeg0777
#print axioms TiltSeg0777.ready
