import TiltDB
import TiltImport
import Zone0728
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1457

private noncomputable def pk5828 : Packet EdenMoment.prices 5828 Bundle0728.v4 :=
  witness% EdenMoment.prices 5828 Zone728.valid4 Bundle0728.v4
private theorem check5828 : test 5828 Bundle0728.v4 (EdenMoment.prices 5828) pk5828.result = true := by decide +kernel
theorem ok5828 : Done EdenMoment.prices 5828 := ⟨Bundle0728.v4,pk5828,check5828⟩

private noncomputable def pk5829 : Packet EdenMoment.prices 5829 Bundle0728.v5 :=
  witness% EdenMoment.prices 5829 Zone728.valid5 Bundle0728.v5
private theorem check5829 : test 5829 Bundle0728.v5 (EdenMoment.prices 5829) pk5829.result = true := by decide +kernel
theorem ok5829 : Done EdenMoment.prices 5829 := ⟨Bundle0728.v5,pk5829,check5829⟩

private noncomputable def pk5830 : Packet EdenMoment.prices 5830 Bundle0728.v6 :=
  witness% EdenMoment.prices 5830 Zone728.valid6 Bundle0728.v6
private theorem check5830 : test 5830 Bundle0728.v6 (EdenMoment.prices 5830) pk5830.result = true := by decide +kernel
theorem ok5830 : Done EdenMoment.prices 5830 := ⟨Bundle0728.v6,pk5830,check5830⟩

private noncomputable def pk5831 : Packet EdenMoment.prices 5831 Bundle0728.v7 :=
  witness% EdenMoment.prices 5831 Zone728.valid7 Bundle0728.v7
private theorem check5831 : test 5831 Bundle0728.v7 (EdenMoment.prices 5831) pk5831.result = true := by decide +kernel
theorem ok5831 : Done EdenMoment.prices 5831 := ⟨Bundle0728.v7,pk5831,check5831⟩
theorem ready : Complete prices 5828 5832 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5828) (EdenMoment.single ok5829)) (EdenMoment.merge (EdenMoment.single ok5830) (EdenMoment.single ok5831)))
end TiltSeg1457
#print axioms TiltSeg1457.ready
