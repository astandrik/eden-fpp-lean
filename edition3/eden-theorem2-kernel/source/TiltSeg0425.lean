import TiltDB
import TiltImport
import Zone0212
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0425

private noncomputable def pk1700 : Packet EdenMoment.prices 1700 Bundle0212.v4 :=
  witness% EdenMoment.prices 1700 Zone212.valid4 Bundle0212.v4
private theorem check1700 : test 1700 Bundle0212.v4 (EdenMoment.prices 1700) pk1700.result = true := by decide +kernel
theorem ok1700 : Done EdenMoment.prices 1700 := ⟨Bundle0212.v4,pk1700,check1700⟩

private noncomputable def pk1701 : Packet EdenMoment.prices 1701 Bundle0212.v5 :=
  witness% EdenMoment.prices 1701 Zone212.valid5 Bundle0212.v5
private theorem check1701 : test 1701 Bundle0212.v5 (EdenMoment.prices 1701) pk1701.result = true := by decide +kernel
theorem ok1701 : Done EdenMoment.prices 1701 := ⟨Bundle0212.v5,pk1701,check1701⟩

private noncomputable def pk1702 : Packet EdenMoment.prices 1702 Bundle0212.v6 :=
  witness% EdenMoment.prices 1702 Zone212.valid6 Bundle0212.v6
private theorem check1702 : test 1702 Bundle0212.v6 (EdenMoment.prices 1702) pk1702.result = true := by decide +kernel
theorem ok1702 : Done EdenMoment.prices 1702 := ⟨Bundle0212.v6,pk1702,check1702⟩

private noncomputable def pk1703 : Packet EdenMoment.prices 1703 Bundle0212.v7 :=
  witness% EdenMoment.prices 1703 Zone212.valid7 Bundle0212.v7
private theorem check1703 : test 1703 Bundle0212.v7 (EdenMoment.prices 1703) pk1703.result = true := by decide +kernel
theorem ok1703 : Done EdenMoment.prices 1703 := ⟨Bundle0212.v7,pk1703,check1703⟩
theorem ready : Complete prices 1700 1704 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1700) (EdenMoment.single ok1701)) (EdenMoment.merge (EdenMoment.single ok1702) (EdenMoment.single ok1703)))
end TiltSeg0425
#print axioms TiltSeg0425.ready
