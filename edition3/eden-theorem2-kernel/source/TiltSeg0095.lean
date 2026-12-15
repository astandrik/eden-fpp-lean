import TiltDB
import TiltImport
import Zone0047
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0095

private noncomputable def pk380 : Packet EdenMoment.prices 380 Bundle0047.v4 :=
  witness% EdenMoment.prices 380 Zone47.valid4 Bundle0047.v4
private theorem check380 : test 380 Bundle0047.v4 (EdenMoment.prices 380) pk380.result = true := by decide +kernel
theorem ok380 : Done EdenMoment.prices 380 := ⟨Bundle0047.v4,pk380,check380⟩

private noncomputable def pk381 : Packet EdenMoment.prices 381 Bundle0047.v5 :=
  witness% EdenMoment.prices 381 Zone47.valid5 Bundle0047.v5
private theorem check381 : test 381 Bundle0047.v5 (EdenMoment.prices 381) pk381.result = true := by decide +kernel
theorem ok381 : Done EdenMoment.prices 381 := ⟨Bundle0047.v5,pk381,check381⟩

private noncomputable def pk382 : Packet EdenMoment.prices 382 Bundle0047.v6 :=
  witness% EdenMoment.prices 382 Zone47.valid6 Bundle0047.v6
private theorem check382 : test 382 Bundle0047.v6 (EdenMoment.prices 382) pk382.result = true := by decide +kernel
theorem ok382 : Done EdenMoment.prices 382 := ⟨Bundle0047.v6,pk382,check382⟩

private noncomputable def pk383 : Packet EdenMoment.prices 383 Bundle0047.v7 :=
  witness% EdenMoment.prices 383 Zone47.valid7 Bundle0047.v7
private theorem check383 : test 383 Bundle0047.v7 (EdenMoment.prices 383) pk383.result = true := by decide +kernel
theorem ok383 : Done EdenMoment.prices 383 := ⟨Bundle0047.v7,pk383,check383⟩
theorem ready : Complete prices 380 384 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok380) (EdenMoment.single ok381)) (EdenMoment.merge (EdenMoment.single ok382) (EdenMoment.single ok383)))
end TiltSeg0095
#print axioms TiltSeg0095.ready
