import TiltDB
import TiltImport
import Zone0705
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1411

private noncomputable def pk5644 : Packet EdenMoment.prices 5644 Bundle0705.v4 :=
  witness% EdenMoment.prices 5644 Zone705.valid4 Bundle0705.v4
private theorem check5644 : test 5644 Bundle0705.v4 (EdenMoment.prices 5644) pk5644.result = true := by decide +kernel
theorem ok5644 : Done EdenMoment.prices 5644 := ⟨Bundle0705.v4,pk5644,check5644⟩

private noncomputable def pk5645 : Packet EdenMoment.prices 5645 Bundle0705.v5 :=
  witness% EdenMoment.prices 5645 Zone705.valid5 Bundle0705.v5
private theorem check5645 : test 5645 Bundle0705.v5 (EdenMoment.prices 5645) pk5645.result = true := by decide +kernel
theorem ok5645 : Done EdenMoment.prices 5645 := ⟨Bundle0705.v5,pk5645,check5645⟩

private noncomputable def pk5646 : Packet EdenMoment.prices 5646 Bundle0705.v6 :=
  witness% EdenMoment.prices 5646 Zone705.valid6 Bundle0705.v6
private theorem check5646 : test 5646 Bundle0705.v6 (EdenMoment.prices 5646) pk5646.result = true := by decide +kernel
theorem ok5646 : Done EdenMoment.prices 5646 := ⟨Bundle0705.v6,pk5646,check5646⟩

private noncomputable def pk5647 : Packet EdenMoment.prices 5647 Bundle0705.v7 :=
  witness% EdenMoment.prices 5647 Zone705.valid7 Bundle0705.v7
private theorem check5647 : test 5647 Bundle0705.v7 (EdenMoment.prices 5647) pk5647.result = true := by decide +kernel
theorem ok5647 : Done EdenMoment.prices 5647 := ⟨Bundle0705.v7,pk5647,check5647⟩
theorem ready : Complete prices 5644 5648 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5644) (EdenMoment.single ok5645)) (EdenMoment.merge (EdenMoment.single ok5646) (EdenMoment.single ok5647)))
end TiltSeg1411
#print axioms TiltSeg1411.ready
