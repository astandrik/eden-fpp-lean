import TiltDB
import TiltImport
import Zone0804
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1609

private noncomputable def pk6436 : Packet EdenMoment.prices 6436 Bundle0804.v4 :=
  witness% EdenMoment.prices 6436 Zone804.valid4 Bundle0804.v4
private theorem check6436 : test 6436 Bundle0804.v4 (EdenMoment.prices 6436) pk6436.result = true := by decide +kernel
theorem ok6436 : Done EdenMoment.prices 6436 := ⟨Bundle0804.v4,pk6436,check6436⟩

private noncomputable def pk6437 : Packet EdenMoment.prices 6437 Bundle0804.v5 :=
  witness% EdenMoment.prices 6437 Zone804.valid5 Bundle0804.v5
private theorem check6437 : test 6437 Bundle0804.v5 (EdenMoment.prices 6437) pk6437.result = true := by decide +kernel
theorem ok6437 : Done EdenMoment.prices 6437 := ⟨Bundle0804.v5,pk6437,check6437⟩

private noncomputable def pk6438 : Packet EdenMoment.prices 6438 Bundle0804.v6 :=
  witness% EdenMoment.prices 6438 Zone804.valid6 Bundle0804.v6
private theorem check6438 : test 6438 Bundle0804.v6 (EdenMoment.prices 6438) pk6438.result = true := by decide +kernel
theorem ok6438 : Done EdenMoment.prices 6438 := ⟨Bundle0804.v6,pk6438,check6438⟩

private noncomputable def pk6439 : Packet EdenMoment.prices 6439 Bundle0804.v7 :=
  witness% EdenMoment.prices 6439 Zone804.valid7 Bundle0804.v7
private theorem check6439 : test 6439 Bundle0804.v7 (EdenMoment.prices 6439) pk6439.result = true := by decide +kernel
theorem ok6439 : Done EdenMoment.prices 6439 := ⟨Bundle0804.v7,pk6439,check6439⟩
theorem ready : Complete prices 6436 6440 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6436) (EdenMoment.single ok6437)) (EdenMoment.merge (EdenMoment.single ok6438) (EdenMoment.single ok6439)))
end TiltSeg1609
#print axioms TiltSeg1609.ready
