import TiltDB
import TiltImport
import Zone0785
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1571

private noncomputable def pk6284 : Packet EdenMoment.prices 6284 Bundle0785.v4 :=
  witness% EdenMoment.prices 6284 Zone785.valid4 Bundle0785.v4
private theorem check6284 : test 6284 Bundle0785.v4 (EdenMoment.prices 6284) pk6284.result = true := by decide +kernel
theorem ok6284 : Done EdenMoment.prices 6284 := ⟨Bundle0785.v4,pk6284,check6284⟩

private noncomputable def pk6285 : Packet EdenMoment.prices 6285 Bundle0785.v5 :=
  witness% EdenMoment.prices 6285 Zone785.valid5 Bundle0785.v5
private theorem check6285 : test 6285 Bundle0785.v5 (EdenMoment.prices 6285) pk6285.result = true := by decide +kernel
theorem ok6285 : Done EdenMoment.prices 6285 := ⟨Bundle0785.v5,pk6285,check6285⟩

private noncomputable def pk6286 : Packet EdenMoment.prices 6286 Bundle0785.v6 :=
  witness% EdenMoment.prices 6286 Zone785.valid6 Bundle0785.v6
private theorem check6286 : test 6286 Bundle0785.v6 (EdenMoment.prices 6286) pk6286.result = true := by decide +kernel
theorem ok6286 : Done EdenMoment.prices 6286 := ⟨Bundle0785.v6,pk6286,check6286⟩

private noncomputable def pk6287 : Packet EdenMoment.prices 6287 Bundle0785.v7 :=
  witness% EdenMoment.prices 6287 Zone785.valid7 Bundle0785.v7
private theorem check6287 : test 6287 Bundle0785.v7 (EdenMoment.prices 6287) pk6287.result = true := by decide +kernel
theorem ok6287 : Done EdenMoment.prices 6287 := ⟨Bundle0785.v7,pk6287,check6287⟩
theorem ready : Complete prices 6284 6288 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6284) (EdenMoment.single ok6285)) (EdenMoment.merge (EdenMoment.single ok6286) (EdenMoment.single ok6287)))
end TiltSeg1571
#print axioms TiltSeg1571.ready
