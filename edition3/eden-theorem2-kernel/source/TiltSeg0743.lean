import TiltDB
import TiltImport
import Zone0371
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0743

private noncomputable def pk2972 : Packet EdenMoment.prices 2972 Bundle0371.v4 :=
  witness% EdenMoment.prices 2972 Zone371.valid4 Bundle0371.v4
private theorem check2972 : test 2972 Bundle0371.v4 (EdenMoment.prices 2972) pk2972.result = true := by decide +kernel
theorem ok2972 : Done EdenMoment.prices 2972 := ⟨Bundle0371.v4,pk2972,check2972⟩

private noncomputable def pk2973 : Packet EdenMoment.prices 2973 Bundle0371.v5 :=
  witness% EdenMoment.prices 2973 Zone371.valid5 Bundle0371.v5
private theorem check2973 : test 2973 Bundle0371.v5 (EdenMoment.prices 2973) pk2973.result = true := by decide +kernel
theorem ok2973 : Done EdenMoment.prices 2973 := ⟨Bundle0371.v5,pk2973,check2973⟩

private noncomputable def pk2974 : Packet EdenMoment.prices 2974 Bundle0371.v6 :=
  witness% EdenMoment.prices 2974 Zone371.valid6 Bundle0371.v6
private theorem check2974 : test 2974 Bundle0371.v6 (EdenMoment.prices 2974) pk2974.result = true := by decide +kernel
theorem ok2974 : Done EdenMoment.prices 2974 := ⟨Bundle0371.v6,pk2974,check2974⟩

private noncomputable def pk2975 : Packet EdenMoment.prices 2975 Bundle0371.v7 :=
  witness% EdenMoment.prices 2975 Zone371.valid7 Bundle0371.v7
private theorem check2975 : test 2975 Bundle0371.v7 (EdenMoment.prices 2975) pk2975.result = true := by decide +kernel
theorem ok2975 : Done EdenMoment.prices 2975 := ⟨Bundle0371.v7,pk2975,check2975⟩
theorem ready : Complete prices 2972 2976 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2972) (EdenMoment.single ok2973)) (EdenMoment.merge (EdenMoment.single ok2974) (EdenMoment.single ok2975)))
end TiltSeg0743
#print axioms TiltSeg0743.ready
