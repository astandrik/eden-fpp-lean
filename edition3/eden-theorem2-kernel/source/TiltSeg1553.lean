import TiltDB
import TiltImport
import Zone0776
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1553

private noncomputable def pk6212 : Packet EdenMoment.prices 6212 Bundle0776.v4 :=
  witness% EdenMoment.prices 6212 Zone776.valid4 Bundle0776.v4
private theorem check6212 : test 6212 Bundle0776.v4 (EdenMoment.prices 6212) pk6212.result = true := by decide +kernel
theorem ok6212 : Done EdenMoment.prices 6212 := ⟨Bundle0776.v4,pk6212,check6212⟩

private noncomputable def pk6213 : Packet EdenMoment.prices 6213 Bundle0776.v5 :=
  witness% EdenMoment.prices 6213 Zone776.valid5 Bundle0776.v5
private theorem check6213 : test 6213 Bundle0776.v5 (EdenMoment.prices 6213) pk6213.result = true := by decide +kernel
theorem ok6213 : Done EdenMoment.prices 6213 := ⟨Bundle0776.v5,pk6213,check6213⟩

private noncomputable def pk6214 : Packet EdenMoment.prices 6214 Bundle0776.v6 :=
  witness% EdenMoment.prices 6214 Zone776.valid6 Bundle0776.v6
private theorem check6214 : test 6214 Bundle0776.v6 (EdenMoment.prices 6214) pk6214.result = true := by decide +kernel
theorem ok6214 : Done EdenMoment.prices 6214 := ⟨Bundle0776.v6,pk6214,check6214⟩

private noncomputable def pk6215 : Packet EdenMoment.prices 6215 Bundle0776.v7 :=
  witness% EdenMoment.prices 6215 Zone776.valid7 Bundle0776.v7
private theorem check6215 : test 6215 Bundle0776.v7 (EdenMoment.prices 6215) pk6215.result = true := by decide +kernel
theorem ok6215 : Done EdenMoment.prices 6215 := ⟨Bundle0776.v7,pk6215,check6215⟩
theorem ready : Complete prices 6212 6216 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6212) (EdenMoment.single ok6213)) (EdenMoment.merge (EdenMoment.single ok6214) (EdenMoment.single ok6215)))
end TiltSeg1553
#print axioms TiltSeg1553.ready
