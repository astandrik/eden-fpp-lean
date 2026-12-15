import TiltDB
import TiltImport
import Zone0813
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1626

private noncomputable def pk6504 : Packet EdenMoment.prices 6504 Bundle0813.v0 :=
  witness% EdenMoment.prices 6504 Zone813.valid0 Bundle0813.v0
private theorem check6504 : test 6504 Bundle0813.v0 (EdenMoment.prices 6504) pk6504.result = true := by decide +kernel
theorem ok6504 : Done EdenMoment.prices 6504 := ⟨Bundle0813.v0,pk6504,check6504⟩

private noncomputable def pk6505 : Packet EdenMoment.prices 6505 Bundle0813.v1 :=
  witness% EdenMoment.prices 6505 Zone813.valid1 Bundle0813.v1
private theorem check6505 : test 6505 Bundle0813.v1 (EdenMoment.prices 6505) pk6505.result = true := by decide +kernel
theorem ok6505 : Done EdenMoment.prices 6505 := ⟨Bundle0813.v1,pk6505,check6505⟩

private noncomputable def pk6506 : Packet EdenMoment.prices 6506 Bundle0813.v2 :=
  witness% EdenMoment.prices 6506 Zone813.valid2 Bundle0813.v2
private theorem check6506 : test 6506 Bundle0813.v2 (EdenMoment.prices 6506) pk6506.result = true := by decide +kernel
theorem ok6506 : Done EdenMoment.prices 6506 := ⟨Bundle0813.v2,pk6506,check6506⟩

private noncomputable def pk6507 : Packet EdenMoment.prices 6507 Bundle0813.v3 :=
  witness% EdenMoment.prices 6507 Zone813.valid3 Bundle0813.v3
private theorem check6507 : test 6507 Bundle0813.v3 (EdenMoment.prices 6507) pk6507.result = true := by decide +kernel
theorem ok6507 : Done EdenMoment.prices 6507 := ⟨Bundle0813.v3,pk6507,check6507⟩
theorem ready : Complete prices 6504 6508 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6504) (EdenMoment.single ok6505)) (EdenMoment.merge (EdenMoment.single ok6506) (EdenMoment.single ok6507)))
end TiltSeg1626
#print axioms TiltSeg1626.ready
