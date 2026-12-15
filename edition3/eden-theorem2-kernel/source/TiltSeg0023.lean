import TiltDB
import TiltImport
import Zone0011
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0023

private noncomputable def pk92 : Packet EdenMoment.prices 92 Bundle0011.v4 :=
  witness% EdenMoment.prices 92 Zone11.valid4 Bundle0011.v4
private theorem check92 : test 92 Bundle0011.v4 (EdenMoment.prices 92) pk92.result = true := by decide +kernel
theorem ok92 : Done EdenMoment.prices 92 := ⟨Bundle0011.v4,pk92,check92⟩

private noncomputable def pk93 : Packet EdenMoment.prices 93 Bundle0011.v5 :=
  witness% EdenMoment.prices 93 Zone11.valid5 Bundle0011.v5
private theorem check93 : test 93 Bundle0011.v5 (EdenMoment.prices 93) pk93.result = true := by decide +kernel
theorem ok93 : Done EdenMoment.prices 93 := ⟨Bundle0011.v5,pk93,check93⟩

private noncomputable def pk94 : Packet EdenMoment.prices 94 Bundle0011.v6 :=
  witness% EdenMoment.prices 94 Zone11.valid6 Bundle0011.v6
private theorem check94 : test 94 Bundle0011.v6 (EdenMoment.prices 94) pk94.result = true := by decide +kernel
theorem ok94 : Done EdenMoment.prices 94 := ⟨Bundle0011.v6,pk94,check94⟩

private noncomputable def pk95 : Packet EdenMoment.prices 95 Bundle0011.v7 :=
  witness% EdenMoment.prices 95 Zone11.valid7 Bundle0011.v7
private theorem check95 : test 95 Bundle0011.v7 (EdenMoment.prices 95) pk95.result = true := by decide +kernel
theorem ok95 : Done EdenMoment.prices 95 := ⟨Bundle0011.v7,pk95,check95⟩
theorem ready : Complete prices 92 96 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok92) (EdenMoment.single ok93)) (EdenMoment.merge (EdenMoment.single ok94) (EdenMoment.single ok95)))
end TiltSeg0023
#print axioms TiltSeg0023.ready
