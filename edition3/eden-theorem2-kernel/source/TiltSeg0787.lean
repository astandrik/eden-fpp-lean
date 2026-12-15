import TiltDB
import TiltImport
import Zone0393
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0787

private noncomputable def pk3148 : Packet EdenMoment.prices 3148 Bundle0393.v4 :=
  witness% EdenMoment.prices 3148 Zone393.valid4 Bundle0393.v4
private theorem check3148 : test 3148 Bundle0393.v4 (EdenMoment.prices 3148) pk3148.result = true := by decide +kernel
theorem ok3148 : Done EdenMoment.prices 3148 := ⟨Bundle0393.v4,pk3148,check3148⟩

private noncomputable def pk3149 : Packet EdenMoment.prices 3149 Bundle0393.v5 :=
  witness% EdenMoment.prices 3149 Zone393.valid5 Bundle0393.v5
private theorem check3149 : test 3149 Bundle0393.v5 (EdenMoment.prices 3149) pk3149.result = true := by decide +kernel
theorem ok3149 : Done EdenMoment.prices 3149 := ⟨Bundle0393.v5,pk3149,check3149⟩

private noncomputable def pk3150 : Packet EdenMoment.prices 3150 Bundle0393.v6 :=
  witness% EdenMoment.prices 3150 Zone393.valid6 Bundle0393.v6
private theorem check3150 : test 3150 Bundle0393.v6 (EdenMoment.prices 3150) pk3150.result = true := by decide +kernel
theorem ok3150 : Done EdenMoment.prices 3150 := ⟨Bundle0393.v6,pk3150,check3150⟩

private noncomputable def pk3151 : Packet EdenMoment.prices 3151 Bundle0393.v7 :=
  witness% EdenMoment.prices 3151 Zone393.valid7 Bundle0393.v7
private theorem check3151 : test 3151 Bundle0393.v7 (EdenMoment.prices 3151) pk3151.result = true := by decide +kernel
theorem ok3151 : Done EdenMoment.prices 3151 := ⟨Bundle0393.v7,pk3151,check3151⟩
theorem ready : Complete prices 3148 3152 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3148) (EdenMoment.single ok3149)) (EdenMoment.merge (EdenMoment.single ok3150) (EdenMoment.single ok3151)))
end TiltSeg0787
#print axioms TiltSeg0787.ready
