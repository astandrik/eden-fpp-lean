import TiltDB
import TiltImport
import Zone0810
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1621

private noncomputable def pk6484 : Packet EdenMoment.prices 6484 Bundle0810.v4 :=
  witness% EdenMoment.prices 6484 Zone810.valid4 Bundle0810.v4
private theorem check6484 : test 6484 Bundle0810.v4 (EdenMoment.prices 6484) pk6484.result = true := by decide +kernel
theorem ok6484 : Done EdenMoment.prices 6484 := ⟨Bundle0810.v4,pk6484,check6484⟩

private noncomputable def pk6485 : Packet EdenMoment.prices 6485 Bundle0810.v5 :=
  witness% EdenMoment.prices 6485 Zone810.valid5 Bundle0810.v5
private theorem check6485 : test 6485 Bundle0810.v5 (EdenMoment.prices 6485) pk6485.result = true := by decide +kernel
theorem ok6485 : Done EdenMoment.prices 6485 := ⟨Bundle0810.v5,pk6485,check6485⟩

private noncomputable def pk6486 : Packet EdenMoment.prices 6486 Bundle0810.v6 :=
  witness% EdenMoment.prices 6486 Zone810.valid6 Bundle0810.v6
private theorem check6486 : test 6486 Bundle0810.v6 (EdenMoment.prices 6486) pk6486.result = true := by decide +kernel
theorem ok6486 : Done EdenMoment.prices 6486 := ⟨Bundle0810.v6,pk6486,check6486⟩

private noncomputable def pk6487 : Packet EdenMoment.prices 6487 Bundle0810.v7 :=
  witness% EdenMoment.prices 6487 Zone810.valid7 Bundle0810.v7
private theorem check6487 : test 6487 Bundle0810.v7 (EdenMoment.prices 6487) pk6487.result = true := by decide +kernel
theorem ok6487 : Done EdenMoment.prices 6487 := ⟨Bundle0810.v7,pk6487,check6487⟩
theorem ready : Complete prices 6484 6488 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6484) (EdenMoment.single ok6485)) (EdenMoment.merge (EdenMoment.single ok6486) (EdenMoment.single ok6487)))
end TiltSeg1621
#print axioms TiltSeg1621.ready
