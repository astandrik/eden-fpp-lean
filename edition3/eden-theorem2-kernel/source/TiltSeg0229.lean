import TiltDB
import TiltImport
import Zone0114
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0229

private noncomputable def pk916 : Packet EdenMoment.prices 916 Bundle0114.v4 :=
  witness% EdenMoment.prices 916 Zone114.valid4 Bundle0114.v4
private theorem check916 : test 916 Bundle0114.v4 (EdenMoment.prices 916) pk916.result = true := by decide +kernel
theorem ok916 : Done EdenMoment.prices 916 := ⟨Bundle0114.v4,pk916,check916⟩

private noncomputable def pk917 : Packet EdenMoment.prices 917 Bundle0114.v5 :=
  witness% EdenMoment.prices 917 Zone114.valid5 Bundle0114.v5
private theorem check917 : test 917 Bundle0114.v5 (EdenMoment.prices 917) pk917.result = true := by decide +kernel
theorem ok917 : Done EdenMoment.prices 917 := ⟨Bundle0114.v5,pk917,check917⟩

private noncomputable def pk918 : Packet EdenMoment.prices 918 Bundle0114.v6 :=
  witness% EdenMoment.prices 918 Zone114.valid6 Bundle0114.v6
private theorem check918 : test 918 Bundle0114.v6 (EdenMoment.prices 918) pk918.result = true := by decide +kernel
theorem ok918 : Done EdenMoment.prices 918 := ⟨Bundle0114.v6,pk918,check918⟩

private noncomputable def pk919 : Packet EdenMoment.prices 919 Bundle0114.v7 :=
  witness% EdenMoment.prices 919 Zone114.valid7 Bundle0114.v7
private theorem check919 : test 919 Bundle0114.v7 (EdenMoment.prices 919) pk919.result = true := by decide +kernel
theorem ok919 : Done EdenMoment.prices 919 := ⟨Bundle0114.v7,pk919,check919⟩
theorem ready : Complete prices 916 920 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok916) (EdenMoment.single ok917)) (EdenMoment.merge (EdenMoment.single ok918) (EdenMoment.single ok919)))
end TiltSeg0229
#print axioms TiltSeg0229.ready
