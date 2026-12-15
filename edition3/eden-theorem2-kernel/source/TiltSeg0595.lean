import TiltDB
import TiltImport
import Zone0297
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0595

private noncomputable def pk2380 : Packet EdenMoment.prices 2380 Bundle0297.v4 :=
  witness% EdenMoment.prices 2380 Zone297.valid4 Bundle0297.v4
private theorem check2380 : test 2380 Bundle0297.v4 (EdenMoment.prices 2380) pk2380.result = true := by decide +kernel
theorem ok2380 : Done EdenMoment.prices 2380 := ⟨Bundle0297.v4,pk2380,check2380⟩

private noncomputable def pk2381 : Packet EdenMoment.prices 2381 Bundle0297.v5 :=
  witness% EdenMoment.prices 2381 Zone297.valid5 Bundle0297.v5
private theorem check2381 : test 2381 Bundle0297.v5 (EdenMoment.prices 2381) pk2381.result = true := by decide +kernel
theorem ok2381 : Done EdenMoment.prices 2381 := ⟨Bundle0297.v5,pk2381,check2381⟩

private noncomputable def pk2382 : Packet EdenMoment.prices 2382 Bundle0297.v6 :=
  witness% EdenMoment.prices 2382 Zone297.valid6 Bundle0297.v6
private theorem check2382 : test 2382 Bundle0297.v6 (EdenMoment.prices 2382) pk2382.result = true := by decide +kernel
theorem ok2382 : Done EdenMoment.prices 2382 := ⟨Bundle0297.v6,pk2382,check2382⟩

private noncomputable def pk2383 : Packet EdenMoment.prices 2383 Bundle0297.v7 :=
  witness% EdenMoment.prices 2383 Zone297.valid7 Bundle0297.v7
private theorem check2383 : test 2383 Bundle0297.v7 (EdenMoment.prices 2383) pk2383.result = true := by decide +kernel
theorem ok2383 : Done EdenMoment.prices 2383 := ⟨Bundle0297.v7,pk2383,check2383⟩
theorem ready : Complete prices 2380 2384 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2380) (EdenMoment.single ok2381)) (EdenMoment.merge (EdenMoment.single ok2382) (EdenMoment.single ok2383)))
end TiltSeg0595
#print axioms TiltSeg0595.ready
