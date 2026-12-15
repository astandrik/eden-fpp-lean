import TiltDB
import TiltImport
import Zone0766
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1533

private noncomputable def pk6132 : Packet EdenMoment.prices 6132 Bundle0766.v4 :=
  witness% EdenMoment.prices 6132 Zone766.valid4 Bundle0766.v4
private theorem check6132 : test 6132 Bundle0766.v4 (EdenMoment.prices 6132) pk6132.result = true := by decide +kernel
theorem ok6132 : Done EdenMoment.prices 6132 := ⟨Bundle0766.v4,pk6132,check6132⟩

private noncomputable def pk6133 : Packet EdenMoment.prices 6133 Bundle0766.v5 :=
  witness% EdenMoment.prices 6133 Zone766.valid5 Bundle0766.v5
private theorem check6133 : test 6133 Bundle0766.v5 (EdenMoment.prices 6133) pk6133.result = true := by decide +kernel
theorem ok6133 : Done EdenMoment.prices 6133 := ⟨Bundle0766.v5,pk6133,check6133⟩

private noncomputable def pk6134 : Packet EdenMoment.prices 6134 Bundle0766.v6 :=
  witness% EdenMoment.prices 6134 Zone766.valid6 Bundle0766.v6
private theorem check6134 : test 6134 Bundle0766.v6 (EdenMoment.prices 6134) pk6134.result = true := by decide +kernel
theorem ok6134 : Done EdenMoment.prices 6134 := ⟨Bundle0766.v6,pk6134,check6134⟩

private noncomputable def pk6135 : Packet EdenMoment.prices 6135 Bundle0766.v7 :=
  witness% EdenMoment.prices 6135 Zone766.valid7 Bundle0766.v7
private theorem check6135 : test 6135 Bundle0766.v7 (EdenMoment.prices 6135) pk6135.result = true := by decide +kernel
theorem ok6135 : Done EdenMoment.prices 6135 := ⟨Bundle0766.v7,pk6135,check6135⟩
theorem ready : Complete prices 6132 6136 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6132) (EdenMoment.single ok6133)) (EdenMoment.merge (EdenMoment.single ok6134) (EdenMoment.single ok6135)))
end TiltSeg1533
#print axioms TiltSeg1533.ready
