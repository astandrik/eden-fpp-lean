import TiltDB
import TiltImport
import Zone0793
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1587

private noncomputable def pk6348 : Packet EdenMoment.prices 6348 Bundle0793.v4 :=
  witness% EdenMoment.prices 6348 Zone793.valid4 Bundle0793.v4
private theorem check6348 : test 6348 Bundle0793.v4 (EdenMoment.prices 6348) pk6348.result = true := by decide +kernel
theorem ok6348 : Done EdenMoment.prices 6348 := ⟨Bundle0793.v4,pk6348,check6348⟩

private noncomputable def pk6349 : Packet EdenMoment.prices 6349 Bundle0793.v5 :=
  witness% EdenMoment.prices 6349 Zone793.valid5 Bundle0793.v5
private theorem check6349 : test 6349 Bundle0793.v5 (EdenMoment.prices 6349) pk6349.result = true := by decide +kernel
theorem ok6349 : Done EdenMoment.prices 6349 := ⟨Bundle0793.v5,pk6349,check6349⟩

private noncomputable def pk6350 : Packet EdenMoment.prices 6350 Bundle0793.v6 :=
  witness% EdenMoment.prices 6350 Zone793.valid6 Bundle0793.v6
private theorem check6350 : test 6350 Bundle0793.v6 (EdenMoment.prices 6350) pk6350.result = true := by decide +kernel
theorem ok6350 : Done EdenMoment.prices 6350 := ⟨Bundle0793.v6,pk6350,check6350⟩

private noncomputable def pk6351 : Packet EdenMoment.prices 6351 Bundle0793.v7 :=
  witness% EdenMoment.prices 6351 Zone793.valid7 Bundle0793.v7
private theorem check6351 : test 6351 Bundle0793.v7 (EdenMoment.prices 6351) pk6351.result = true := by decide +kernel
theorem ok6351 : Done EdenMoment.prices 6351 := ⟨Bundle0793.v7,pk6351,check6351⟩
theorem ready : Complete prices 6348 6352 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6348) (EdenMoment.single ok6349)) (EdenMoment.merge (EdenMoment.single ok6350) (EdenMoment.single ok6351)))
end TiltSeg1587
#print axioms TiltSeg1587.ready
