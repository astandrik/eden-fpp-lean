import TiltDB
import TiltImport
import Zone0814
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1628

private noncomputable def pk6512 : Packet EdenMoment.prices 6512 Bundle0814.v0 :=
  witness% EdenMoment.prices 6512 Zone814.valid0 Bundle0814.v0
private theorem check6512 : test 6512 Bundle0814.v0 (EdenMoment.prices 6512) pk6512.result = true := by decide +kernel
theorem ok6512 : Done EdenMoment.prices 6512 := ⟨Bundle0814.v0,pk6512,check6512⟩

private noncomputable def pk6513 : Packet EdenMoment.prices 6513 Bundle0814.v1 :=
  witness% EdenMoment.prices 6513 Zone814.valid1 Bundle0814.v1
private theorem check6513 : test 6513 Bundle0814.v1 (EdenMoment.prices 6513) pk6513.result = true := by decide +kernel
theorem ok6513 : Done EdenMoment.prices 6513 := ⟨Bundle0814.v1,pk6513,check6513⟩

private noncomputable def pk6514 : Packet EdenMoment.prices 6514 Bundle0814.v2 :=
  witness% EdenMoment.prices 6514 Zone814.valid2 Bundle0814.v2
private theorem check6514 : test 6514 Bundle0814.v2 (EdenMoment.prices 6514) pk6514.result = true := by decide +kernel
theorem ok6514 : Done EdenMoment.prices 6514 := ⟨Bundle0814.v2,pk6514,check6514⟩

private noncomputable def pk6515 : Packet EdenMoment.prices 6515 Bundle0814.v3 :=
  witness% EdenMoment.prices 6515 Zone814.valid3 Bundle0814.v3
private theorem check6515 : test 6515 Bundle0814.v3 (EdenMoment.prices 6515) pk6515.result = true := by decide +kernel
theorem ok6515 : Done EdenMoment.prices 6515 := ⟨Bundle0814.v3,pk6515,check6515⟩
theorem ready : Complete prices 6512 6516 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6512) (EdenMoment.single ok6513)) (EdenMoment.merge (EdenMoment.single ok6514) (EdenMoment.single ok6515)))
end TiltSeg1628
#print axioms TiltSeg1628.ready
