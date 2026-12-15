import TiltDB
import TiltImport
import Zone0048
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0097

private noncomputable def pk388 : Packet EdenMoment.prices 388 Bundle0048.v4 :=
  witness% EdenMoment.prices 388 Zone48.valid4 Bundle0048.v4
private theorem check388 : test 388 Bundle0048.v4 (EdenMoment.prices 388) pk388.result = true := by decide +kernel
theorem ok388 : Done EdenMoment.prices 388 := ⟨Bundle0048.v4,pk388,check388⟩

private noncomputable def pk389 : Packet EdenMoment.prices 389 Bundle0048.v5 :=
  witness% EdenMoment.prices 389 Zone48.valid5 Bundle0048.v5
private theorem check389 : test 389 Bundle0048.v5 (EdenMoment.prices 389) pk389.result = true := by decide +kernel
theorem ok389 : Done EdenMoment.prices 389 := ⟨Bundle0048.v5,pk389,check389⟩

private noncomputable def pk390 : Packet EdenMoment.prices 390 Bundle0048.v6 :=
  witness% EdenMoment.prices 390 Zone48.valid6 Bundle0048.v6
private theorem check390 : test 390 Bundle0048.v6 (EdenMoment.prices 390) pk390.result = true := by decide +kernel
theorem ok390 : Done EdenMoment.prices 390 := ⟨Bundle0048.v6,pk390,check390⟩

private noncomputable def pk391 : Packet EdenMoment.prices 391 Bundle0048.v7 :=
  witness% EdenMoment.prices 391 Zone48.valid7 Bundle0048.v7
private theorem check391 : test 391 Bundle0048.v7 (EdenMoment.prices 391) pk391.result = true := by decide +kernel
theorem ok391 : Done EdenMoment.prices 391 := ⟨Bundle0048.v7,pk391,check391⟩
theorem ready : Complete prices 388 392 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok388) (EdenMoment.single ok389)) (EdenMoment.merge (EdenMoment.single ok390) (EdenMoment.single ok391)))
end TiltSeg0097
#print axioms TiltSeg0097.ready
