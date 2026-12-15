import TiltDB
import TiltImport
import Zone0697
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1395

private noncomputable def pk5580 : Packet EdenMoment.prices 5580 Bundle0697.v4 :=
  witness% EdenMoment.prices 5580 Zone697.valid4 Bundle0697.v4
private theorem check5580 : test 5580 Bundle0697.v4 (EdenMoment.prices 5580) pk5580.result = true := by decide +kernel
theorem ok5580 : Done EdenMoment.prices 5580 := ⟨Bundle0697.v4,pk5580,check5580⟩

private noncomputable def pk5581 : Packet EdenMoment.prices 5581 Bundle0697.v5 :=
  witness% EdenMoment.prices 5581 Zone697.valid5 Bundle0697.v5
private theorem check5581 : test 5581 Bundle0697.v5 (EdenMoment.prices 5581) pk5581.result = true := by decide +kernel
theorem ok5581 : Done EdenMoment.prices 5581 := ⟨Bundle0697.v5,pk5581,check5581⟩

private noncomputable def pk5582 : Packet EdenMoment.prices 5582 Bundle0697.v6 :=
  witness% EdenMoment.prices 5582 Zone697.valid6 Bundle0697.v6
private theorem check5582 : test 5582 Bundle0697.v6 (EdenMoment.prices 5582) pk5582.result = true := by decide +kernel
theorem ok5582 : Done EdenMoment.prices 5582 := ⟨Bundle0697.v6,pk5582,check5582⟩

private noncomputable def pk5583 : Packet EdenMoment.prices 5583 Bundle0697.v7 :=
  witness% EdenMoment.prices 5583 Zone697.valid7 Bundle0697.v7
private theorem check5583 : test 5583 Bundle0697.v7 (EdenMoment.prices 5583) pk5583.result = true := by decide +kernel
theorem ok5583 : Done EdenMoment.prices 5583 := ⟨Bundle0697.v7,pk5583,check5583⟩
theorem ready : Complete prices 5580 5584 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5580) (EdenMoment.single ok5581)) (EdenMoment.merge (EdenMoment.single ok5582) (EdenMoment.single ok5583)))
end TiltSeg1395
#print axioms TiltSeg1395.ready
