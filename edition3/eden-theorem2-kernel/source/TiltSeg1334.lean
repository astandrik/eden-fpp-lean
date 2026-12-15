import TiltDB
import TiltImport
import Zone0667
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1334

private noncomputable def pk5336 : Packet EdenMoment.prices 5336 Bundle0667.v0 :=
  witness% EdenMoment.prices 5336 Zone667.valid0 Bundle0667.v0
private theorem check5336 : test 5336 Bundle0667.v0 (EdenMoment.prices 5336) pk5336.result = true := by decide +kernel
theorem ok5336 : Done EdenMoment.prices 5336 := ⟨Bundle0667.v0,pk5336,check5336⟩

private noncomputable def pk5337 : Packet EdenMoment.prices 5337 Bundle0667.v1 :=
  witness% EdenMoment.prices 5337 Zone667.valid1 Bundle0667.v1
private theorem check5337 : test 5337 Bundle0667.v1 (EdenMoment.prices 5337) pk5337.result = true := by decide +kernel
theorem ok5337 : Done EdenMoment.prices 5337 := ⟨Bundle0667.v1,pk5337,check5337⟩

private noncomputable def pk5338 : Packet EdenMoment.prices 5338 Bundle0667.v2 :=
  witness% EdenMoment.prices 5338 Zone667.valid2 Bundle0667.v2
private theorem check5338 : test 5338 Bundle0667.v2 (EdenMoment.prices 5338) pk5338.result = true := by decide +kernel
theorem ok5338 : Done EdenMoment.prices 5338 := ⟨Bundle0667.v2,pk5338,check5338⟩

private noncomputable def pk5339 : Packet EdenMoment.prices 5339 Bundle0667.v3 :=
  witness% EdenMoment.prices 5339 Zone667.valid3 Bundle0667.v3
private theorem check5339 : test 5339 Bundle0667.v3 (EdenMoment.prices 5339) pk5339.result = true := by decide +kernel
theorem ok5339 : Done EdenMoment.prices 5339 := ⟨Bundle0667.v3,pk5339,check5339⟩
theorem ready : Complete prices 5336 5340 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5336) (EdenMoment.single ok5337)) (EdenMoment.merge (EdenMoment.single ok5338) (EdenMoment.single ok5339)))
end TiltSeg1334
#print axioms TiltSeg1334.ready
