import TiltDB
import TiltImport
import Zone0493
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0987

private noncomputable def pk3948 : Packet EdenMoment.prices 3948 Bundle0493.v4 :=
  witness% EdenMoment.prices 3948 Zone493.valid4 Bundle0493.v4
private theorem check3948 : test 3948 Bundle0493.v4 (EdenMoment.prices 3948) pk3948.result = true := by decide +kernel
theorem ok3948 : Done EdenMoment.prices 3948 := ⟨Bundle0493.v4,pk3948,check3948⟩

private noncomputable def pk3949 : Packet EdenMoment.prices 3949 Bundle0493.v5 :=
  witness% EdenMoment.prices 3949 Zone493.valid5 Bundle0493.v5
private theorem check3949 : test 3949 Bundle0493.v5 (EdenMoment.prices 3949) pk3949.result = true := by decide +kernel
theorem ok3949 : Done EdenMoment.prices 3949 := ⟨Bundle0493.v5,pk3949,check3949⟩

private noncomputable def pk3950 : Packet EdenMoment.prices 3950 Bundle0493.v6 :=
  witness% EdenMoment.prices 3950 Zone493.valid6 Bundle0493.v6
private theorem check3950 : test 3950 Bundle0493.v6 (EdenMoment.prices 3950) pk3950.result = true := by decide +kernel
theorem ok3950 : Done EdenMoment.prices 3950 := ⟨Bundle0493.v6,pk3950,check3950⟩

private noncomputable def pk3951 : Packet EdenMoment.prices 3951 Bundle0493.v7 :=
  witness% EdenMoment.prices 3951 Zone493.valid7 Bundle0493.v7
private theorem check3951 : test 3951 Bundle0493.v7 (EdenMoment.prices 3951) pk3951.result = true := by decide +kernel
theorem ok3951 : Done EdenMoment.prices 3951 := ⟨Bundle0493.v7,pk3951,check3951⟩
theorem ready : Complete prices 3948 3952 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3948) (EdenMoment.single ok3949)) (EdenMoment.merge (EdenMoment.single ok3950) (EdenMoment.single ok3951)))
end TiltSeg0987
#print axioms TiltSeg0987.ready
