import TiltDB
import TiltImport
import Zone0494
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0989

private noncomputable def pk3956 : Packet EdenMoment.prices 3956 Bundle0494.v4 :=
  witness% EdenMoment.prices 3956 Zone494.valid4 Bundle0494.v4
private theorem check3956 : test 3956 Bundle0494.v4 (EdenMoment.prices 3956) pk3956.result = true := by decide +kernel
theorem ok3956 : Done EdenMoment.prices 3956 := ⟨Bundle0494.v4,pk3956,check3956⟩

private noncomputable def pk3957 : Packet EdenMoment.prices 3957 Bundle0494.v5 :=
  witness% EdenMoment.prices 3957 Zone494.valid5 Bundle0494.v5
private theorem check3957 : test 3957 Bundle0494.v5 (EdenMoment.prices 3957) pk3957.result = true := by decide +kernel
theorem ok3957 : Done EdenMoment.prices 3957 := ⟨Bundle0494.v5,pk3957,check3957⟩

private noncomputable def pk3958 : Packet EdenMoment.prices 3958 Bundle0494.v6 :=
  witness% EdenMoment.prices 3958 Zone494.valid6 Bundle0494.v6
private theorem check3958 : test 3958 Bundle0494.v6 (EdenMoment.prices 3958) pk3958.result = true := by decide +kernel
theorem ok3958 : Done EdenMoment.prices 3958 := ⟨Bundle0494.v6,pk3958,check3958⟩

private noncomputable def pk3959 : Packet EdenMoment.prices 3959 Bundle0494.v7 :=
  witness% EdenMoment.prices 3959 Zone494.valid7 Bundle0494.v7
private theorem check3959 : test 3959 Bundle0494.v7 (EdenMoment.prices 3959) pk3959.result = true := by decide +kernel
theorem ok3959 : Done EdenMoment.prices 3959 := ⟨Bundle0494.v7,pk3959,check3959⟩
theorem ready : Complete prices 3956 3960 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3956) (EdenMoment.single ok3957)) (EdenMoment.merge (EdenMoment.single ok3958) (EdenMoment.single ok3959)))
end TiltSeg0989
#print axioms TiltSeg0989.ready
