import TiltDB
import TiltImport
import Zone0782
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1565

private noncomputable def pk6260 : Packet EdenMoment.prices 6260 Bundle0782.v4 :=
  witness% EdenMoment.prices 6260 Zone782.valid4 Bundle0782.v4
private theorem check6260 : test 6260 Bundle0782.v4 (EdenMoment.prices 6260) pk6260.result = true := by decide +kernel
theorem ok6260 : Done EdenMoment.prices 6260 := ⟨Bundle0782.v4,pk6260,check6260⟩

private noncomputable def pk6261 : Packet EdenMoment.prices 6261 Bundle0782.v5 :=
  witness% EdenMoment.prices 6261 Zone782.valid5 Bundle0782.v5
private theorem check6261 : test 6261 Bundle0782.v5 (EdenMoment.prices 6261) pk6261.result = true := by decide +kernel
theorem ok6261 : Done EdenMoment.prices 6261 := ⟨Bundle0782.v5,pk6261,check6261⟩

private noncomputable def pk6262 : Packet EdenMoment.prices 6262 Bundle0782.v6 :=
  witness% EdenMoment.prices 6262 Zone782.valid6 Bundle0782.v6
private theorem check6262 : test 6262 Bundle0782.v6 (EdenMoment.prices 6262) pk6262.result = true := by decide +kernel
theorem ok6262 : Done EdenMoment.prices 6262 := ⟨Bundle0782.v6,pk6262,check6262⟩

private noncomputable def pk6263 : Packet EdenMoment.prices 6263 Bundle0782.v7 :=
  witness% EdenMoment.prices 6263 Zone782.valid7 Bundle0782.v7
private theorem check6263 : test 6263 Bundle0782.v7 (EdenMoment.prices 6263) pk6263.result = true := by decide +kernel
theorem ok6263 : Done EdenMoment.prices 6263 := ⟨Bundle0782.v7,pk6263,check6263⟩
theorem ready : Complete prices 6260 6264 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6260) (EdenMoment.single ok6261)) (EdenMoment.merge (EdenMoment.single ok6262) (EdenMoment.single ok6263)))
end TiltSeg1565
#print axioms TiltSeg1565.ready
