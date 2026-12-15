import TiltDB
import TiltImport
import Zone0054
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0109

private noncomputable def pk436 : Packet EdenMoment.prices 436 Bundle0054.v4 :=
  witness% EdenMoment.prices 436 Zone54.valid4 Bundle0054.v4
private theorem check436 : test 436 Bundle0054.v4 (EdenMoment.prices 436) pk436.result = true := by decide +kernel
theorem ok436 : Done EdenMoment.prices 436 := ⟨Bundle0054.v4,pk436,check436⟩

private noncomputable def pk437 : Packet EdenMoment.prices 437 Bundle0054.v5 :=
  witness% EdenMoment.prices 437 Zone54.valid5 Bundle0054.v5
private theorem check437 : test 437 Bundle0054.v5 (EdenMoment.prices 437) pk437.result = true := by decide +kernel
theorem ok437 : Done EdenMoment.prices 437 := ⟨Bundle0054.v5,pk437,check437⟩

private noncomputable def pk438 : Packet EdenMoment.prices 438 Bundle0054.v6 :=
  witness% EdenMoment.prices 438 Zone54.valid6 Bundle0054.v6
private theorem check438 : test 438 Bundle0054.v6 (EdenMoment.prices 438) pk438.result = true := by decide +kernel
theorem ok438 : Done EdenMoment.prices 438 := ⟨Bundle0054.v6,pk438,check438⟩

private noncomputable def pk439 : Packet EdenMoment.prices 439 Bundle0054.v7 :=
  witness% EdenMoment.prices 439 Zone54.valid7 Bundle0054.v7
private theorem check439 : test 439 Bundle0054.v7 (EdenMoment.prices 439) pk439.result = true := by decide +kernel
theorem ok439 : Done EdenMoment.prices 439 := ⟨Bundle0054.v7,pk439,check439⟩
theorem ready : Complete prices 436 440 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok436) (EdenMoment.single ok437)) (EdenMoment.merge (EdenMoment.single ok438) (EdenMoment.single ok439)))
end TiltSeg0109
#print axioms TiltSeg0109.ready
