import TiltDB
import TiltImport
import Zone0361
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0723

private noncomputable def pk2892 : Packet EdenMoment.prices 2892 Bundle0361.v4 :=
  witness% EdenMoment.prices 2892 Zone361.valid4 Bundle0361.v4
private theorem check2892 : test 2892 Bundle0361.v4 (EdenMoment.prices 2892) pk2892.result = true := by decide +kernel
theorem ok2892 : Done EdenMoment.prices 2892 := ⟨Bundle0361.v4,pk2892,check2892⟩

private noncomputable def pk2893 : Packet EdenMoment.prices 2893 Bundle0361.v5 :=
  witness% EdenMoment.prices 2893 Zone361.valid5 Bundle0361.v5
private theorem check2893 : test 2893 Bundle0361.v5 (EdenMoment.prices 2893) pk2893.result = true := by decide +kernel
theorem ok2893 : Done EdenMoment.prices 2893 := ⟨Bundle0361.v5,pk2893,check2893⟩

private noncomputable def pk2894 : Packet EdenMoment.prices 2894 Bundle0361.v6 :=
  witness% EdenMoment.prices 2894 Zone361.valid6 Bundle0361.v6
private theorem check2894 : test 2894 Bundle0361.v6 (EdenMoment.prices 2894) pk2894.result = true := by decide +kernel
theorem ok2894 : Done EdenMoment.prices 2894 := ⟨Bundle0361.v6,pk2894,check2894⟩

private noncomputable def pk2895 : Packet EdenMoment.prices 2895 Bundle0361.v7 :=
  witness% EdenMoment.prices 2895 Zone361.valid7 Bundle0361.v7
private theorem check2895 : test 2895 Bundle0361.v7 (EdenMoment.prices 2895) pk2895.result = true := by decide +kernel
theorem ok2895 : Done EdenMoment.prices 2895 := ⟨Bundle0361.v7,pk2895,check2895⟩
theorem ready : Complete prices 2892 2896 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2892) (EdenMoment.single ok2893)) (EdenMoment.merge (EdenMoment.single ok2894) (EdenMoment.single ok2895)))
end TiltSeg0723
#print axioms TiltSeg0723.ready
