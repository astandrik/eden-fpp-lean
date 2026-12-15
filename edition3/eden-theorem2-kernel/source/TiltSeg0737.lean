import TiltDB
import TiltImport
import Zone0368
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0737

private noncomputable def pk2948 : Packet EdenMoment.prices 2948 Bundle0368.v4 :=
  witness% EdenMoment.prices 2948 Zone368.valid4 Bundle0368.v4
private theorem check2948 : test 2948 Bundle0368.v4 (EdenMoment.prices 2948) pk2948.result = true := by decide +kernel
theorem ok2948 : Done EdenMoment.prices 2948 := ⟨Bundle0368.v4,pk2948,check2948⟩

private noncomputable def pk2949 : Packet EdenMoment.prices 2949 Bundle0368.v5 :=
  witness% EdenMoment.prices 2949 Zone368.valid5 Bundle0368.v5
private theorem check2949 : test 2949 Bundle0368.v5 (EdenMoment.prices 2949) pk2949.result = true := by decide +kernel
theorem ok2949 : Done EdenMoment.prices 2949 := ⟨Bundle0368.v5,pk2949,check2949⟩

private noncomputable def pk2950 : Packet EdenMoment.prices 2950 Bundle0368.v6 :=
  witness% EdenMoment.prices 2950 Zone368.valid6 Bundle0368.v6
private theorem check2950 : test 2950 Bundle0368.v6 (EdenMoment.prices 2950) pk2950.result = true := by decide +kernel
theorem ok2950 : Done EdenMoment.prices 2950 := ⟨Bundle0368.v6,pk2950,check2950⟩

private noncomputable def pk2951 : Packet EdenMoment.prices 2951 Bundle0368.v7 :=
  witness% EdenMoment.prices 2951 Zone368.valid7 Bundle0368.v7
private theorem check2951 : test 2951 Bundle0368.v7 (EdenMoment.prices 2951) pk2951.result = true := by decide +kernel
theorem ok2951 : Done EdenMoment.prices 2951 := ⟨Bundle0368.v7,pk2951,check2951⟩
theorem ready : Complete prices 2948 2952 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2948) (EdenMoment.single ok2949)) (EdenMoment.merge (EdenMoment.single ok2950) (EdenMoment.single ok2951)))
end TiltSeg0737
#print axioms TiltSeg0737.ready
