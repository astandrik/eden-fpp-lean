import TiltDB
import TiltImport
import Zone0740
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1481

private noncomputable def pk5924 : Packet EdenMoment.prices 5924 Bundle0740.v4 :=
  witness% EdenMoment.prices 5924 Zone740.valid4 Bundle0740.v4
private theorem check5924 : test 5924 Bundle0740.v4 (EdenMoment.prices 5924) pk5924.result = true := by decide +kernel
theorem ok5924 : Done EdenMoment.prices 5924 := ⟨Bundle0740.v4,pk5924,check5924⟩

private noncomputable def pk5925 : Packet EdenMoment.prices 5925 Bundle0740.v5 :=
  witness% EdenMoment.prices 5925 Zone740.valid5 Bundle0740.v5
private theorem check5925 : test 5925 Bundle0740.v5 (EdenMoment.prices 5925) pk5925.result = true := by decide +kernel
theorem ok5925 : Done EdenMoment.prices 5925 := ⟨Bundle0740.v5,pk5925,check5925⟩

private noncomputable def pk5926 : Packet EdenMoment.prices 5926 Bundle0740.v6 :=
  witness% EdenMoment.prices 5926 Zone740.valid6 Bundle0740.v6
private theorem check5926 : test 5926 Bundle0740.v6 (EdenMoment.prices 5926) pk5926.result = true := by decide +kernel
theorem ok5926 : Done EdenMoment.prices 5926 := ⟨Bundle0740.v6,pk5926,check5926⟩

private noncomputable def pk5927 : Packet EdenMoment.prices 5927 Bundle0740.v7 :=
  witness% EdenMoment.prices 5927 Zone740.valid7 Bundle0740.v7
private theorem check5927 : test 5927 Bundle0740.v7 (EdenMoment.prices 5927) pk5927.result = true := by decide +kernel
theorem ok5927 : Done EdenMoment.prices 5927 := ⟨Bundle0740.v7,pk5927,check5927⟩
theorem ready : Complete prices 5924 5928 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5924) (EdenMoment.single ok5925)) (EdenMoment.merge (EdenMoment.single ok5926) (EdenMoment.single ok5927)))
end TiltSeg1481
#print axioms TiltSeg1481.ready
