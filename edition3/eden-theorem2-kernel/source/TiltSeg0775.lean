import TiltDB
import TiltImport
import Zone0387
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0775

private noncomputable def pk3100 : Packet EdenMoment.prices 3100 Bundle0387.v4 :=
  witness% EdenMoment.prices 3100 Zone387.valid4 Bundle0387.v4
private theorem check3100 : test 3100 Bundle0387.v4 (EdenMoment.prices 3100) pk3100.result = true := by decide +kernel
theorem ok3100 : Done EdenMoment.prices 3100 := ⟨Bundle0387.v4,pk3100,check3100⟩

private noncomputable def pk3101 : Packet EdenMoment.prices 3101 Bundle0387.v5 :=
  witness% EdenMoment.prices 3101 Zone387.valid5 Bundle0387.v5
private theorem check3101 : test 3101 Bundle0387.v5 (EdenMoment.prices 3101) pk3101.result = true := by decide +kernel
theorem ok3101 : Done EdenMoment.prices 3101 := ⟨Bundle0387.v5,pk3101,check3101⟩

private noncomputable def pk3102 : Packet EdenMoment.prices 3102 Bundle0387.v6 :=
  witness% EdenMoment.prices 3102 Zone387.valid6 Bundle0387.v6
private theorem check3102 : test 3102 Bundle0387.v6 (EdenMoment.prices 3102) pk3102.result = true := by decide +kernel
theorem ok3102 : Done EdenMoment.prices 3102 := ⟨Bundle0387.v6,pk3102,check3102⟩

private noncomputable def pk3103 : Packet EdenMoment.prices 3103 Bundle0387.v7 :=
  witness% EdenMoment.prices 3103 Zone387.valid7 Bundle0387.v7
private theorem check3103 : test 3103 Bundle0387.v7 (EdenMoment.prices 3103) pk3103.result = true := by decide +kernel
theorem ok3103 : Done EdenMoment.prices 3103 := ⟨Bundle0387.v7,pk3103,check3103⟩
theorem ready : Complete prices 3100 3104 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3100) (EdenMoment.single ok3101)) (EdenMoment.merge (EdenMoment.single ok3102) (EdenMoment.single ok3103)))
end TiltSeg0775
#print axioms TiltSeg0775.ready
