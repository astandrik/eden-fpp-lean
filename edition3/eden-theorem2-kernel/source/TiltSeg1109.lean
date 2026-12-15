import TiltDB
import TiltImport
import Zone0554
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1109

private noncomputable def pk4436 : Packet EdenMoment.prices 4436 Bundle0554.v4 :=
  witness% EdenMoment.prices 4436 Zone554.valid4 Bundle0554.v4
private theorem check4436 : test 4436 Bundle0554.v4 (EdenMoment.prices 4436) pk4436.result = true := by decide +kernel
theorem ok4436 : Done EdenMoment.prices 4436 := ⟨Bundle0554.v4,pk4436,check4436⟩

private noncomputable def pk4437 : Packet EdenMoment.prices 4437 Bundle0554.v5 :=
  witness% EdenMoment.prices 4437 Zone554.valid5 Bundle0554.v5
private theorem check4437 : test 4437 Bundle0554.v5 (EdenMoment.prices 4437) pk4437.result = true := by decide +kernel
theorem ok4437 : Done EdenMoment.prices 4437 := ⟨Bundle0554.v5,pk4437,check4437⟩

private noncomputable def pk4438 : Packet EdenMoment.prices 4438 Bundle0554.v6 :=
  witness% EdenMoment.prices 4438 Zone554.valid6 Bundle0554.v6
private theorem check4438 : test 4438 Bundle0554.v6 (EdenMoment.prices 4438) pk4438.result = true := by decide +kernel
theorem ok4438 : Done EdenMoment.prices 4438 := ⟨Bundle0554.v6,pk4438,check4438⟩

private noncomputable def pk4439 : Packet EdenMoment.prices 4439 Bundle0554.v7 :=
  witness% EdenMoment.prices 4439 Zone554.valid7 Bundle0554.v7
private theorem check4439 : test 4439 Bundle0554.v7 (EdenMoment.prices 4439) pk4439.result = true := by decide +kernel
theorem ok4439 : Done EdenMoment.prices 4439 := ⟨Bundle0554.v7,pk4439,check4439⟩
theorem ready : Complete prices 4436 4440 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4436) (EdenMoment.single ok4437)) (EdenMoment.merge (EdenMoment.single ok4438) (EdenMoment.single ok4439)))
end TiltSeg1109
#print axioms TiltSeg1109.ready
