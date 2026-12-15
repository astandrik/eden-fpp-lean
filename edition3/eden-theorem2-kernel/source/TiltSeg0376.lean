import TiltDB
import TiltImport
import Zone0188
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0376

private noncomputable def pk1504 : Packet EdenMoment.prices 1504 Bundle0188.v0 :=
  witness% EdenMoment.prices 1504 Zone188.valid0 Bundle0188.v0
private theorem check1504 : test 1504 Bundle0188.v0 (EdenMoment.prices 1504) pk1504.result = true := by decide +kernel
theorem ok1504 : Done EdenMoment.prices 1504 := ⟨Bundle0188.v0,pk1504,check1504⟩

private noncomputable def pk1505 : Packet EdenMoment.prices 1505 Bundle0188.v1 :=
  witness% EdenMoment.prices 1505 Zone188.valid1 Bundle0188.v1
private theorem check1505 : test 1505 Bundle0188.v1 (EdenMoment.prices 1505) pk1505.result = true := by decide +kernel
theorem ok1505 : Done EdenMoment.prices 1505 := ⟨Bundle0188.v1,pk1505,check1505⟩

private noncomputable def pk1506 : Packet EdenMoment.prices 1506 Bundle0188.v2 :=
  witness% EdenMoment.prices 1506 Zone188.valid2 Bundle0188.v2
private theorem check1506 : test 1506 Bundle0188.v2 (EdenMoment.prices 1506) pk1506.result = true := by decide +kernel
theorem ok1506 : Done EdenMoment.prices 1506 := ⟨Bundle0188.v2,pk1506,check1506⟩

private noncomputable def pk1507 : Packet EdenMoment.prices 1507 Bundle0188.v3 :=
  witness% EdenMoment.prices 1507 Zone188.valid3 Bundle0188.v3
private theorem check1507 : test 1507 Bundle0188.v3 (EdenMoment.prices 1507) pk1507.result = true := by decide +kernel
theorem ok1507 : Done EdenMoment.prices 1507 := ⟨Bundle0188.v3,pk1507,check1507⟩
theorem ready : Complete prices 1504 1508 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1504) (EdenMoment.single ok1505)) (EdenMoment.merge (EdenMoment.single ok1506) (EdenMoment.single ok1507)))
end TiltSeg0376
#print axioms TiltSeg0376.ready
