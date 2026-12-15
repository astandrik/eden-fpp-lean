import TiltDB
import TiltImport
import Zone0798
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1597

private noncomputable def pk6388 : Packet EdenMoment.prices 6388 Bundle0798.v4 :=
  witness% EdenMoment.prices 6388 Zone798.valid4 Bundle0798.v4
private theorem check6388 : test 6388 Bundle0798.v4 (EdenMoment.prices 6388) pk6388.result = true := by decide +kernel
theorem ok6388 : Done EdenMoment.prices 6388 := ⟨Bundle0798.v4,pk6388,check6388⟩

private noncomputable def pk6389 : Packet EdenMoment.prices 6389 Bundle0798.v5 :=
  witness% EdenMoment.prices 6389 Zone798.valid5 Bundle0798.v5
private theorem check6389 : test 6389 Bundle0798.v5 (EdenMoment.prices 6389) pk6389.result = true := by decide +kernel
theorem ok6389 : Done EdenMoment.prices 6389 := ⟨Bundle0798.v5,pk6389,check6389⟩

private noncomputable def pk6390 : Packet EdenMoment.prices 6390 Bundle0798.v6 :=
  witness% EdenMoment.prices 6390 Zone798.valid6 Bundle0798.v6
private theorem check6390 : test 6390 Bundle0798.v6 (EdenMoment.prices 6390) pk6390.result = true := by decide +kernel
theorem ok6390 : Done EdenMoment.prices 6390 := ⟨Bundle0798.v6,pk6390,check6390⟩

private noncomputable def pk6391 : Packet EdenMoment.prices 6391 Bundle0798.v7 :=
  witness% EdenMoment.prices 6391 Zone798.valid7 Bundle0798.v7
private theorem check6391 : test 6391 Bundle0798.v7 (EdenMoment.prices 6391) pk6391.result = true := by decide +kernel
theorem ok6391 : Done EdenMoment.prices 6391 := ⟨Bundle0798.v7,pk6391,check6391⟩
theorem ready : Complete prices 6388 6392 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6388) (EdenMoment.single ok6389)) (EdenMoment.merge (EdenMoment.single ok6390) (EdenMoment.single ok6391)))
end TiltSeg1597
#print axioms TiltSeg1597.ready
