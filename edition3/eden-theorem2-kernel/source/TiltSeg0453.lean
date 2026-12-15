import TiltDB
import TiltImport
import Zone0226
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0453

private noncomputable def pk1812 : Packet EdenMoment.prices 1812 Bundle0226.v4 :=
  witness% EdenMoment.prices 1812 Zone226.valid4 Bundle0226.v4
private theorem check1812 : test 1812 Bundle0226.v4 (EdenMoment.prices 1812) pk1812.result = true := by decide +kernel
theorem ok1812 : Done EdenMoment.prices 1812 := ⟨Bundle0226.v4,pk1812,check1812⟩

private noncomputable def pk1813 : Packet EdenMoment.prices 1813 Bundle0226.v5 :=
  witness% EdenMoment.prices 1813 Zone226.valid5 Bundle0226.v5
private theorem check1813 : test 1813 Bundle0226.v5 (EdenMoment.prices 1813) pk1813.result = true := by decide +kernel
theorem ok1813 : Done EdenMoment.prices 1813 := ⟨Bundle0226.v5,pk1813,check1813⟩

private noncomputable def pk1814 : Packet EdenMoment.prices 1814 Bundle0226.v6 :=
  witness% EdenMoment.prices 1814 Zone226.valid6 Bundle0226.v6
private theorem check1814 : test 1814 Bundle0226.v6 (EdenMoment.prices 1814) pk1814.result = true := by decide +kernel
theorem ok1814 : Done EdenMoment.prices 1814 := ⟨Bundle0226.v6,pk1814,check1814⟩

private noncomputable def pk1815 : Packet EdenMoment.prices 1815 Bundle0226.v7 :=
  witness% EdenMoment.prices 1815 Zone226.valid7 Bundle0226.v7
private theorem check1815 : test 1815 Bundle0226.v7 (EdenMoment.prices 1815) pk1815.result = true := by decide +kernel
theorem ok1815 : Done EdenMoment.prices 1815 := ⟨Bundle0226.v7,pk1815,check1815⟩
theorem ready : Complete prices 1812 1816 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1812) (EdenMoment.single ok1813)) (EdenMoment.merge (EdenMoment.single ok1814) (EdenMoment.single ok1815)))
end TiltSeg0453
#print axioms TiltSeg0453.ready
