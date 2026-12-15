import TiltDB
import TiltImport
import Zone0094
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0188

private noncomputable def pk752 : Packet EdenMoment.prices 752 Bundle0094.v0 :=
  witness% EdenMoment.prices 752 Zone94.valid0 Bundle0094.v0
private theorem check752 : test 752 Bundle0094.v0 (EdenMoment.prices 752) pk752.result = true := by decide +kernel
theorem ok752 : Done EdenMoment.prices 752 := ⟨Bundle0094.v0,pk752,check752⟩

private noncomputable def pk753 : Packet EdenMoment.prices 753 Bundle0094.v1 :=
  witness% EdenMoment.prices 753 Zone94.valid1 Bundle0094.v1
private theorem check753 : test 753 Bundle0094.v1 (EdenMoment.prices 753) pk753.result = true := by decide +kernel
theorem ok753 : Done EdenMoment.prices 753 := ⟨Bundle0094.v1,pk753,check753⟩

private noncomputable def pk754 : Packet EdenMoment.prices 754 Bundle0094.v2 :=
  witness% EdenMoment.prices 754 Zone94.valid2 Bundle0094.v2
private theorem check754 : test 754 Bundle0094.v2 (EdenMoment.prices 754) pk754.result = true := by decide +kernel
theorem ok754 : Done EdenMoment.prices 754 := ⟨Bundle0094.v2,pk754,check754⟩

private noncomputable def pk755 : Packet EdenMoment.prices 755 Bundle0094.v3 :=
  witness% EdenMoment.prices 755 Zone94.valid3 Bundle0094.v3
private theorem check755 : test 755 Bundle0094.v3 (EdenMoment.prices 755) pk755.result = true := by decide +kernel
theorem ok755 : Done EdenMoment.prices 755 := ⟨Bundle0094.v3,pk755,check755⟩
theorem ready : Complete prices 752 756 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok752) (EdenMoment.single ok753)) (EdenMoment.merge (EdenMoment.single ok754) (EdenMoment.single ok755)))
end TiltSeg0188
#print axioms TiltSeg0188.ready
