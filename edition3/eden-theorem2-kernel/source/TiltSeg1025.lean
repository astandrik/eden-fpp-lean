import TiltDB
import TiltImport
import Zone0512
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1025

private noncomputable def pk4100 : Packet EdenMoment.prices 4100 Bundle0512.v4 :=
  witness% EdenMoment.prices 4100 Zone512.valid4 Bundle0512.v4
private theorem check4100 : test 4100 Bundle0512.v4 (EdenMoment.prices 4100) pk4100.result = true := by decide +kernel
theorem ok4100 : Done EdenMoment.prices 4100 := ⟨Bundle0512.v4,pk4100,check4100⟩

private noncomputable def pk4101 : Packet EdenMoment.prices 4101 Bundle0512.v5 :=
  witness% EdenMoment.prices 4101 Zone512.valid5 Bundle0512.v5
private theorem check4101 : test 4101 Bundle0512.v5 (EdenMoment.prices 4101) pk4101.result = true := by decide +kernel
theorem ok4101 : Done EdenMoment.prices 4101 := ⟨Bundle0512.v5,pk4101,check4101⟩

private noncomputable def pk4102 : Packet EdenMoment.prices 4102 Bundle0512.v6 :=
  witness% EdenMoment.prices 4102 Zone512.valid6 Bundle0512.v6
private theorem check4102 : test 4102 Bundle0512.v6 (EdenMoment.prices 4102) pk4102.result = true := by decide +kernel
theorem ok4102 : Done EdenMoment.prices 4102 := ⟨Bundle0512.v6,pk4102,check4102⟩

private noncomputable def pk4103 : Packet EdenMoment.prices 4103 Bundle0512.v7 :=
  witness% EdenMoment.prices 4103 Zone512.valid7 Bundle0512.v7
private theorem check4103 : test 4103 Bundle0512.v7 (EdenMoment.prices 4103) pk4103.result = true := by decide +kernel
theorem ok4103 : Done EdenMoment.prices 4103 := ⟨Bundle0512.v7,pk4103,check4103⟩
theorem ready : Complete prices 4100 4104 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4100) (EdenMoment.single ok4101)) (EdenMoment.merge (EdenMoment.single ok4102) (EdenMoment.single ok4103)))
end TiltSeg1025
#print axioms TiltSeg1025.ready
