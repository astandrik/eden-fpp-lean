import TiltDB
import TiltImport
import Zone0667
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1335

private noncomputable def pk5340 : Packet EdenMoment.prices 5340 Bundle0667.v4 :=
  witness% EdenMoment.prices 5340 Zone667.valid4 Bundle0667.v4
private theorem check5340 : test 5340 Bundle0667.v4 (EdenMoment.prices 5340) pk5340.result = true := by decide +kernel
theorem ok5340 : Done EdenMoment.prices 5340 := ⟨Bundle0667.v4,pk5340,check5340⟩

private noncomputable def pk5341 : Packet EdenMoment.prices 5341 Bundle0667.v5 :=
  witness% EdenMoment.prices 5341 Zone667.valid5 Bundle0667.v5
private theorem check5341 : test 5341 Bundle0667.v5 (EdenMoment.prices 5341) pk5341.result = true := by decide +kernel
theorem ok5341 : Done EdenMoment.prices 5341 := ⟨Bundle0667.v5,pk5341,check5341⟩

private noncomputable def pk5342 : Packet EdenMoment.prices 5342 Bundle0667.v6 :=
  witness% EdenMoment.prices 5342 Zone667.valid6 Bundle0667.v6
private theorem check5342 : test 5342 Bundle0667.v6 (EdenMoment.prices 5342) pk5342.result = true := by decide +kernel
theorem ok5342 : Done EdenMoment.prices 5342 := ⟨Bundle0667.v6,pk5342,check5342⟩

private noncomputable def pk5343 : Packet EdenMoment.prices 5343 Bundle0667.v7 :=
  witness% EdenMoment.prices 5343 Zone667.valid7 Bundle0667.v7
private theorem check5343 : test 5343 Bundle0667.v7 (EdenMoment.prices 5343) pk5343.result = true := by decide +kernel
theorem ok5343 : Done EdenMoment.prices 5343 := ⟨Bundle0667.v7,pk5343,check5343⟩
theorem ready : Complete prices 5340 5344 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5340) (EdenMoment.single ok5341)) (EdenMoment.merge (EdenMoment.single ok5342) (EdenMoment.single ok5343)))
end TiltSeg1335
#print axioms TiltSeg1335.ready
