import TiltDB
import TiltImport
import Zone0739
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1479

private noncomputable def pk5916 : Packet EdenMoment.prices 5916 Bundle0739.v4 :=
  witness% EdenMoment.prices 5916 Zone739.valid4 Bundle0739.v4
private theorem check5916 : test 5916 Bundle0739.v4 (EdenMoment.prices 5916) pk5916.result = true := by decide +kernel
theorem ok5916 : Done EdenMoment.prices 5916 := ⟨Bundle0739.v4,pk5916,check5916⟩

private noncomputable def pk5917 : Packet EdenMoment.prices 5917 Bundle0739.v5 :=
  witness% EdenMoment.prices 5917 Zone739.valid5 Bundle0739.v5
private theorem check5917 : test 5917 Bundle0739.v5 (EdenMoment.prices 5917) pk5917.result = true := by decide +kernel
theorem ok5917 : Done EdenMoment.prices 5917 := ⟨Bundle0739.v5,pk5917,check5917⟩

private noncomputable def pk5918 : Packet EdenMoment.prices 5918 Bundle0739.v6 :=
  witness% EdenMoment.prices 5918 Zone739.valid6 Bundle0739.v6
private theorem check5918 : test 5918 Bundle0739.v6 (EdenMoment.prices 5918) pk5918.result = true := by decide +kernel
theorem ok5918 : Done EdenMoment.prices 5918 := ⟨Bundle0739.v6,pk5918,check5918⟩

private noncomputable def pk5919 : Packet EdenMoment.prices 5919 Bundle0739.v7 :=
  witness% EdenMoment.prices 5919 Zone739.valid7 Bundle0739.v7
private theorem check5919 : test 5919 Bundle0739.v7 (EdenMoment.prices 5919) pk5919.result = true := by decide +kernel
theorem ok5919 : Done EdenMoment.prices 5919 := ⟨Bundle0739.v7,pk5919,check5919⟩
theorem ready : Complete prices 5916 5920 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5916) (EdenMoment.single ok5917)) (EdenMoment.merge (EdenMoment.single ok5918) (EdenMoment.single ok5919)))
end TiltSeg1479
#print axioms TiltSeg1479.ready
