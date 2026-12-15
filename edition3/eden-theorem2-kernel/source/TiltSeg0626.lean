import TiltDB
import TiltImport
import Zone0313
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0626

private noncomputable def pk2504 : Packet EdenMoment.prices 2504 Bundle0313.v0 :=
  witness% EdenMoment.prices 2504 Zone313.valid0 Bundle0313.v0
private theorem check2504 : test 2504 Bundle0313.v0 (EdenMoment.prices 2504) pk2504.result = true := by decide +kernel
theorem ok2504 : Done EdenMoment.prices 2504 := ⟨Bundle0313.v0,pk2504,check2504⟩

private noncomputable def pk2505 : Packet EdenMoment.prices 2505 Bundle0313.v1 :=
  witness% EdenMoment.prices 2505 Zone313.valid1 Bundle0313.v1
private theorem check2505 : test 2505 Bundle0313.v1 (EdenMoment.prices 2505) pk2505.result = true := by decide +kernel
theorem ok2505 : Done EdenMoment.prices 2505 := ⟨Bundle0313.v1,pk2505,check2505⟩

private noncomputable def pk2506 : Packet EdenMoment.prices 2506 Bundle0313.v2 :=
  witness% EdenMoment.prices 2506 Zone313.valid2 Bundle0313.v2
private theorem check2506 : test 2506 Bundle0313.v2 (EdenMoment.prices 2506) pk2506.result = true := by decide +kernel
theorem ok2506 : Done EdenMoment.prices 2506 := ⟨Bundle0313.v2,pk2506,check2506⟩

private noncomputable def pk2507 : Packet EdenMoment.prices 2507 Bundle0313.v3 :=
  witness% EdenMoment.prices 2507 Zone313.valid3 Bundle0313.v3
private theorem check2507 : test 2507 Bundle0313.v3 (EdenMoment.prices 2507) pk2507.result = true := by decide +kernel
theorem ok2507 : Done EdenMoment.prices 2507 := ⟨Bundle0313.v3,pk2507,check2507⟩
theorem ready : Complete prices 2504 2508 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2504) (EdenMoment.single ok2505)) (EdenMoment.merge (EdenMoment.single ok2506) (EdenMoment.single ok2507)))
end TiltSeg0626
#print axioms TiltSeg0626.ready
