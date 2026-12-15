import TiltDB
import TiltImport
import Zone0790
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1580

private noncomputable def pk6320 : Packet EdenMoment.prices 6320 Bundle0790.v0 :=
  witness% EdenMoment.prices 6320 Zone790.valid0 Bundle0790.v0
private theorem check6320 : test 6320 Bundle0790.v0 (EdenMoment.prices 6320) pk6320.result = true := by decide +kernel
theorem ok6320 : Done EdenMoment.prices 6320 := ⟨Bundle0790.v0,pk6320,check6320⟩

private noncomputable def pk6321 : Packet EdenMoment.prices 6321 Bundle0790.v1 :=
  witness% EdenMoment.prices 6321 Zone790.valid1 Bundle0790.v1
private theorem check6321 : test 6321 Bundle0790.v1 (EdenMoment.prices 6321) pk6321.result = true := by decide +kernel
theorem ok6321 : Done EdenMoment.prices 6321 := ⟨Bundle0790.v1,pk6321,check6321⟩

private noncomputable def pk6322 : Packet EdenMoment.prices 6322 Bundle0790.v2 :=
  witness% EdenMoment.prices 6322 Zone790.valid2 Bundle0790.v2
private theorem check6322 : test 6322 Bundle0790.v2 (EdenMoment.prices 6322) pk6322.result = true := by decide +kernel
theorem ok6322 : Done EdenMoment.prices 6322 := ⟨Bundle0790.v2,pk6322,check6322⟩

private noncomputable def pk6323 : Packet EdenMoment.prices 6323 Bundle0790.v3 :=
  witness% EdenMoment.prices 6323 Zone790.valid3 Bundle0790.v3
private theorem check6323 : test 6323 Bundle0790.v3 (EdenMoment.prices 6323) pk6323.result = true := by decide +kernel
theorem ok6323 : Done EdenMoment.prices 6323 := ⟨Bundle0790.v3,pk6323,check6323⟩
theorem ready : Complete prices 6320 6324 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6320) (EdenMoment.single ok6321)) (EdenMoment.merge (EdenMoment.single ok6322) (EdenMoment.single ok6323)))
end TiltSeg1580
#print axioms TiltSeg1580.ready
