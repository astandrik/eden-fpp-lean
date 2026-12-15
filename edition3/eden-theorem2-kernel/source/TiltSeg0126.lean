import TiltDB
import TiltImport
import Zone0063
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0126

private noncomputable def pk504 : Packet EdenMoment.prices 504 Bundle0063.v0 :=
  witness% EdenMoment.prices 504 Zone63.valid0 Bundle0063.v0
private theorem check504 : test 504 Bundle0063.v0 (EdenMoment.prices 504) pk504.result = true := by decide +kernel
theorem ok504 : Done EdenMoment.prices 504 := ⟨Bundle0063.v0,pk504,check504⟩

private noncomputable def pk505 : Packet EdenMoment.prices 505 Bundle0063.v1 :=
  witness% EdenMoment.prices 505 Zone63.valid1 Bundle0063.v1
private theorem check505 : test 505 Bundle0063.v1 (EdenMoment.prices 505) pk505.result = true := by decide +kernel
theorem ok505 : Done EdenMoment.prices 505 := ⟨Bundle0063.v1,pk505,check505⟩

private noncomputable def pk506 : Packet EdenMoment.prices 506 Bundle0063.v2 :=
  witness% EdenMoment.prices 506 Zone63.valid2 Bundle0063.v2
private theorem check506 : test 506 Bundle0063.v2 (EdenMoment.prices 506) pk506.result = true := by decide +kernel
theorem ok506 : Done EdenMoment.prices 506 := ⟨Bundle0063.v2,pk506,check506⟩

private noncomputable def pk507 : Packet EdenMoment.prices 507 Bundle0063.v3 :=
  witness% EdenMoment.prices 507 Zone63.valid3 Bundle0063.v3
private theorem check507 : test 507 Bundle0063.v3 (EdenMoment.prices 507) pk507.result = true := by decide +kernel
theorem ok507 : Done EdenMoment.prices 507 := ⟨Bundle0063.v3,pk507,check507⟩
theorem ready : Complete prices 504 508 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok504) (EdenMoment.single ok505)) (EdenMoment.merge (EdenMoment.single ok506) (EdenMoment.single ok507)))
end TiltSeg0126
#print axioms TiltSeg0126.ready
