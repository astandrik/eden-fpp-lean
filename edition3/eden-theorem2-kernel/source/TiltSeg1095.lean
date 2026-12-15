import TiltDB
import TiltImport
import Zone0547
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1095

private noncomputable def pk4380 : Packet EdenMoment.prices 4380 Bundle0547.v4 :=
  witness% EdenMoment.prices 4380 Zone547.valid4 Bundle0547.v4
private theorem check4380 : test 4380 Bundle0547.v4 (EdenMoment.prices 4380) pk4380.result = true := by decide +kernel
theorem ok4380 : Done EdenMoment.prices 4380 := ⟨Bundle0547.v4,pk4380,check4380⟩

private noncomputable def pk4381 : Packet EdenMoment.prices 4381 Bundle0547.v5 :=
  witness% EdenMoment.prices 4381 Zone547.valid5 Bundle0547.v5
private theorem check4381 : test 4381 Bundle0547.v5 (EdenMoment.prices 4381) pk4381.result = true := by decide +kernel
theorem ok4381 : Done EdenMoment.prices 4381 := ⟨Bundle0547.v5,pk4381,check4381⟩

private noncomputable def pk4382 : Packet EdenMoment.prices 4382 Bundle0547.v6 :=
  witness% EdenMoment.prices 4382 Zone547.valid6 Bundle0547.v6
private theorem check4382 : test 4382 Bundle0547.v6 (EdenMoment.prices 4382) pk4382.result = true := by decide +kernel
theorem ok4382 : Done EdenMoment.prices 4382 := ⟨Bundle0547.v6,pk4382,check4382⟩

private noncomputable def pk4383 : Packet EdenMoment.prices 4383 Bundle0547.v7 :=
  witness% EdenMoment.prices 4383 Zone547.valid7 Bundle0547.v7
private theorem check4383 : test 4383 Bundle0547.v7 (EdenMoment.prices 4383) pk4383.result = true := by decide +kernel
theorem ok4383 : Done EdenMoment.prices 4383 := ⟨Bundle0547.v7,pk4383,check4383⟩
theorem ready : Complete prices 4380 4384 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4380) (EdenMoment.single ok4381)) (EdenMoment.merge (EdenMoment.single ok4382) (EdenMoment.single ok4383)))
end TiltSeg1095
#print axioms TiltSeg1095.ready
