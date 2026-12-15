import TiltDB
import TiltImport
import Zone0754
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1508

private noncomputable def pk6032 : Packet EdenMoment.prices 6032 Bundle0754.v0 :=
  witness% EdenMoment.prices 6032 Zone754.valid0 Bundle0754.v0
private theorem check6032 : test 6032 Bundle0754.v0 (EdenMoment.prices 6032) pk6032.result = true := by decide +kernel
theorem ok6032 : Done EdenMoment.prices 6032 := ⟨Bundle0754.v0,pk6032,check6032⟩

private noncomputable def pk6033 : Packet EdenMoment.prices 6033 Bundle0754.v1 :=
  witness% EdenMoment.prices 6033 Zone754.valid1 Bundle0754.v1
private theorem check6033 : test 6033 Bundle0754.v1 (EdenMoment.prices 6033) pk6033.result = true := by decide +kernel
theorem ok6033 : Done EdenMoment.prices 6033 := ⟨Bundle0754.v1,pk6033,check6033⟩

private noncomputable def pk6034 : Packet EdenMoment.prices 6034 Bundle0754.v2 :=
  witness% EdenMoment.prices 6034 Zone754.valid2 Bundle0754.v2
private theorem check6034 : test 6034 Bundle0754.v2 (EdenMoment.prices 6034) pk6034.result = true := by decide +kernel
theorem ok6034 : Done EdenMoment.prices 6034 := ⟨Bundle0754.v2,pk6034,check6034⟩

private noncomputable def pk6035 : Packet EdenMoment.prices 6035 Bundle0754.v3 :=
  witness% EdenMoment.prices 6035 Zone754.valid3 Bundle0754.v3
private theorem check6035 : test 6035 Bundle0754.v3 (EdenMoment.prices 6035) pk6035.result = true := by decide +kernel
theorem ok6035 : Done EdenMoment.prices 6035 := ⟨Bundle0754.v3,pk6035,check6035⟩
theorem ready : Complete prices 6032 6036 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6032) (EdenMoment.single ok6033)) (EdenMoment.merge (EdenMoment.single ok6034) (EdenMoment.single ok6035)))
end TiltSeg1508
#print axioms TiltSeg1508.ready
