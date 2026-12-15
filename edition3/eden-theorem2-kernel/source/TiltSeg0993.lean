import TiltDB
import TiltImport
import Zone0496
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0993

private noncomputable def pk3972 : Packet EdenMoment.prices 3972 Bundle0496.v4 :=
  witness% EdenMoment.prices 3972 Zone496.valid4 Bundle0496.v4
private theorem check3972 : test 3972 Bundle0496.v4 (EdenMoment.prices 3972) pk3972.result = true := by decide +kernel
theorem ok3972 : Done EdenMoment.prices 3972 := ⟨Bundle0496.v4,pk3972,check3972⟩

private noncomputable def pk3973 : Packet EdenMoment.prices 3973 Bundle0496.v5 :=
  witness% EdenMoment.prices 3973 Zone496.valid5 Bundle0496.v5
private theorem check3973 : test 3973 Bundle0496.v5 (EdenMoment.prices 3973) pk3973.result = true := by decide +kernel
theorem ok3973 : Done EdenMoment.prices 3973 := ⟨Bundle0496.v5,pk3973,check3973⟩

private noncomputable def pk3974 : Packet EdenMoment.prices 3974 Bundle0496.v6 :=
  witness% EdenMoment.prices 3974 Zone496.valid6 Bundle0496.v6
private theorem check3974 : test 3974 Bundle0496.v6 (EdenMoment.prices 3974) pk3974.result = true := by decide +kernel
theorem ok3974 : Done EdenMoment.prices 3974 := ⟨Bundle0496.v6,pk3974,check3974⟩

private noncomputable def pk3975 : Packet EdenMoment.prices 3975 Bundle0496.v7 :=
  witness% EdenMoment.prices 3975 Zone496.valid7 Bundle0496.v7
private theorem check3975 : test 3975 Bundle0496.v7 (EdenMoment.prices 3975) pk3975.result = true := by decide +kernel
theorem ok3975 : Done EdenMoment.prices 3975 := ⟨Bundle0496.v7,pk3975,check3975⟩
theorem ready : Complete prices 3972 3976 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3972) (EdenMoment.single ok3973)) (EdenMoment.merge (EdenMoment.single ok3974) (EdenMoment.single ok3975)))
end TiltSeg0993
#print axioms TiltSeg0993.ready
