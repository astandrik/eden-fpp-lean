import TiltDB
import TiltImport
import Zone0398
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0797

private noncomputable def pk3188 : Packet EdenMoment.prices 3188 Bundle0398.v4 :=
  witness% EdenMoment.prices 3188 Zone398.valid4 Bundle0398.v4
private theorem check3188 : test 3188 Bundle0398.v4 (EdenMoment.prices 3188) pk3188.result = true := by decide +kernel
theorem ok3188 : Done EdenMoment.prices 3188 := ⟨Bundle0398.v4,pk3188,check3188⟩

private noncomputable def pk3189 : Packet EdenMoment.prices 3189 Bundle0398.v5 :=
  witness% EdenMoment.prices 3189 Zone398.valid5 Bundle0398.v5
private theorem check3189 : test 3189 Bundle0398.v5 (EdenMoment.prices 3189) pk3189.result = true := by decide +kernel
theorem ok3189 : Done EdenMoment.prices 3189 := ⟨Bundle0398.v5,pk3189,check3189⟩

private noncomputable def pk3190 : Packet EdenMoment.prices 3190 Bundle0398.v6 :=
  witness% EdenMoment.prices 3190 Zone398.valid6 Bundle0398.v6
private theorem check3190 : test 3190 Bundle0398.v6 (EdenMoment.prices 3190) pk3190.result = true := by decide +kernel
theorem ok3190 : Done EdenMoment.prices 3190 := ⟨Bundle0398.v6,pk3190,check3190⟩

private noncomputable def pk3191 : Packet EdenMoment.prices 3191 Bundle0398.v7 :=
  witness% EdenMoment.prices 3191 Zone398.valid7 Bundle0398.v7
private theorem check3191 : test 3191 Bundle0398.v7 (EdenMoment.prices 3191) pk3191.result = true := by decide +kernel
theorem ok3191 : Done EdenMoment.prices 3191 := ⟨Bundle0398.v7,pk3191,check3191⟩
theorem ready : Complete prices 3188 3192 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3188) (EdenMoment.single ok3189)) (EdenMoment.merge (EdenMoment.single ok3190) (EdenMoment.single ok3191)))
end TiltSeg0797
#print axioms TiltSeg0797.ready
