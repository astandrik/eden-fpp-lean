import TiltDB
import TiltImport
import Zone0063
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0127

private noncomputable def pk508 : Packet EdenMoment.prices 508 Bundle0063.v4 :=
  witness% EdenMoment.prices 508 Zone63.valid4 Bundle0063.v4
private theorem check508 : test 508 Bundle0063.v4 (EdenMoment.prices 508) pk508.result = true := by decide +kernel
theorem ok508 : Done EdenMoment.prices 508 := ⟨Bundle0063.v4,pk508,check508⟩

private noncomputable def pk509 : Packet EdenMoment.prices 509 Bundle0063.v5 :=
  witness% EdenMoment.prices 509 Zone63.valid5 Bundle0063.v5
private theorem check509 : test 509 Bundle0063.v5 (EdenMoment.prices 509) pk509.result = true := by decide +kernel
theorem ok509 : Done EdenMoment.prices 509 := ⟨Bundle0063.v5,pk509,check509⟩

private noncomputable def pk510 : Packet EdenMoment.prices 510 Bundle0063.v6 :=
  witness% EdenMoment.prices 510 Zone63.valid6 Bundle0063.v6
private theorem check510 : test 510 Bundle0063.v6 (EdenMoment.prices 510) pk510.result = true := by decide +kernel
theorem ok510 : Done EdenMoment.prices 510 := ⟨Bundle0063.v6,pk510,check510⟩

private noncomputable def pk511 : Packet EdenMoment.prices 511 Bundle0063.v7 :=
  witness% EdenMoment.prices 511 Zone63.valid7 Bundle0063.v7
private theorem check511 : test 511 Bundle0063.v7 (EdenMoment.prices 511) pk511.result = true := by decide +kernel
theorem ok511 : Done EdenMoment.prices 511 := ⟨Bundle0063.v7,pk511,check511⟩
theorem ready : Complete prices 508 512 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok508) (EdenMoment.single ok509)) (EdenMoment.merge (EdenMoment.single ok510) (EdenMoment.single ok511)))
end TiltSeg0127
#print axioms TiltSeg0127.ready
