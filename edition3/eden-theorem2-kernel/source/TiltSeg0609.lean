import TiltDB
import TiltImport
import Zone0304
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0609

private noncomputable def pk2436 : Packet EdenMoment.prices 2436 Bundle0304.v4 :=
  witness% EdenMoment.prices 2436 Zone304.valid4 Bundle0304.v4
private theorem check2436 : test 2436 Bundle0304.v4 (EdenMoment.prices 2436) pk2436.result = true := by decide +kernel
theorem ok2436 : Done EdenMoment.prices 2436 := ⟨Bundle0304.v4,pk2436,check2436⟩

private noncomputable def pk2437 : Packet EdenMoment.prices 2437 Bundle0304.v5 :=
  witness% EdenMoment.prices 2437 Zone304.valid5 Bundle0304.v5
private theorem check2437 : test 2437 Bundle0304.v5 (EdenMoment.prices 2437) pk2437.result = true := by decide +kernel
theorem ok2437 : Done EdenMoment.prices 2437 := ⟨Bundle0304.v5,pk2437,check2437⟩

private noncomputable def pk2438 : Packet EdenMoment.prices 2438 Bundle0304.v6 :=
  witness% EdenMoment.prices 2438 Zone304.valid6 Bundle0304.v6
private theorem check2438 : test 2438 Bundle0304.v6 (EdenMoment.prices 2438) pk2438.result = true := by decide +kernel
theorem ok2438 : Done EdenMoment.prices 2438 := ⟨Bundle0304.v6,pk2438,check2438⟩

private noncomputable def pk2439 : Packet EdenMoment.prices 2439 Bundle0304.v7 :=
  witness% EdenMoment.prices 2439 Zone304.valid7 Bundle0304.v7
private theorem check2439 : test 2439 Bundle0304.v7 (EdenMoment.prices 2439) pk2439.result = true := by decide +kernel
theorem ok2439 : Done EdenMoment.prices 2439 := ⟨Bundle0304.v7,pk2439,check2439⟩
theorem ready : Complete prices 2436 2440 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2436) (EdenMoment.single ok2437)) (EdenMoment.merge (EdenMoment.single ok2438) (EdenMoment.single ok2439)))
end TiltSeg0609
#print axioms TiltSeg0609.ready
