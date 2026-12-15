import TiltDB
import TiltImport
import Zone0726
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1453

private noncomputable def pk5812 : Packet EdenMoment.prices 5812 Bundle0726.v4 :=
  witness% EdenMoment.prices 5812 Zone726.valid4 Bundle0726.v4
private theorem check5812 : test 5812 Bundle0726.v4 (EdenMoment.prices 5812) pk5812.result = true := by decide +kernel
theorem ok5812 : Done EdenMoment.prices 5812 := ⟨Bundle0726.v4,pk5812,check5812⟩

private noncomputable def pk5813 : Packet EdenMoment.prices 5813 Bundle0726.v5 :=
  witness% EdenMoment.prices 5813 Zone726.valid5 Bundle0726.v5
private theorem check5813 : test 5813 Bundle0726.v5 (EdenMoment.prices 5813) pk5813.result = true := by decide +kernel
theorem ok5813 : Done EdenMoment.prices 5813 := ⟨Bundle0726.v5,pk5813,check5813⟩

private noncomputable def pk5814 : Packet EdenMoment.prices 5814 Bundle0726.v6 :=
  witness% EdenMoment.prices 5814 Zone726.valid6 Bundle0726.v6
private theorem check5814 : test 5814 Bundle0726.v6 (EdenMoment.prices 5814) pk5814.result = true := by decide +kernel
theorem ok5814 : Done EdenMoment.prices 5814 := ⟨Bundle0726.v6,pk5814,check5814⟩

private noncomputable def pk5815 : Packet EdenMoment.prices 5815 Bundle0726.v7 :=
  witness% EdenMoment.prices 5815 Zone726.valid7 Bundle0726.v7
private theorem check5815 : test 5815 Bundle0726.v7 (EdenMoment.prices 5815) pk5815.result = true := by decide +kernel
theorem ok5815 : Done EdenMoment.prices 5815 := ⟨Bundle0726.v7,pk5815,check5815⟩
theorem ready : Complete prices 5812 5816 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5812) (EdenMoment.single ok5813)) (EdenMoment.merge (EdenMoment.single ok5814) (EdenMoment.single ok5815)))
end TiltSeg1453
#print axioms TiltSeg1453.ready
