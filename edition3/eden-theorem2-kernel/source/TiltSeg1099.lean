import TiltDB
import TiltImport
import Zone0549
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1099

private noncomputable def pk4396 : Packet EdenMoment.prices 4396 Bundle0549.v4 :=
  witness% EdenMoment.prices 4396 Zone549.valid4 Bundle0549.v4
private theorem check4396 : test 4396 Bundle0549.v4 (EdenMoment.prices 4396) pk4396.result = true := by decide +kernel
theorem ok4396 : Done EdenMoment.prices 4396 := ⟨Bundle0549.v4,pk4396,check4396⟩

private noncomputable def pk4397 : Packet EdenMoment.prices 4397 Bundle0549.v5 :=
  witness% EdenMoment.prices 4397 Zone549.valid5 Bundle0549.v5
private theorem check4397 : test 4397 Bundle0549.v5 (EdenMoment.prices 4397) pk4397.result = true := by decide +kernel
theorem ok4397 : Done EdenMoment.prices 4397 := ⟨Bundle0549.v5,pk4397,check4397⟩

private noncomputable def pk4398 : Packet EdenMoment.prices 4398 Bundle0549.v6 :=
  witness% EdenMoment.prices 4398 Zone549.valid6 Bundle0549.v6
private theorem check4398 : test 4398 Bundle0549.v6 (EdenMoment.prices 4398) pk4398.result = true := by decide +kernel
theorem ok4398 : Done EdenMoment.prices 4398 := ⟨Bundle0549.v6,pk4398,check4398⟩

private noncomputable def pk4399 : Packet EdenMoment.prices 4399 Bundle0549.v7 :=
  witness% EdenMoment.prices 4399 Zone549.valid7 Bundle0549.v7
private theorem check4399 : test 4399 Bundle0549.v7 (EdenMoment.prices 4399) pk4399.result = true := by decide +kernel
theorem ok4399 : Done EdenMoment.prices 4399 := ⟨Bundle0549.v7,pk4399,check4399⟩
theorem ready : Complete prices 4396 4400 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4396) (EdenMoment.single ok4397)) (EdenMoment.merge (EdenMoment.single ok4398) (EdenMoment.single ok4399)))
end TiltSeg1099
#print axioms TiltSeg1099.ready
