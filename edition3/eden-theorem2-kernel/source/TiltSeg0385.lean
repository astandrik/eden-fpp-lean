import TiltDB
import TiltImport
import Zone0192
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0385

private noncomputable def pk1540 : Packet EdenMoment.prices 1540 Bundle0192.v4 :=
  witness% EdenMoment.prices 1540 Zone192.valid4 Bundle0192.v4
private theorem check1540 : test 1540 Bundle0192.v4 (EdenMoment.prices 1540) pk1540.result = true := by decide +kernel
theorem ok1540 : Done EdenMoment.prices 1540 := ⟨Bundle0192.v4,pk1540,check1540⟩

private noncomputable def pk1541 : Packet EdenMoment.prices 1541 Bundle0192.v5 :=
  witness% EdenMoment.prices 1541 Zone192.valid5 Bundle0192.v5
private theorem check1541 : test 1541 Bundle0192.v5 (EdenMoment.prices 1541) pk1541.result = true := by decide +kernel
theorem ok1541 : Done EdenMoment.prices 1541 := ⟨Bundle0192.v5,pk1541,check1541⟩

private noncomputable def pk1542 : Packet EdenMoment.prices 1542 Bundle0192.v6 :=
  witness% EdenMoment.prices 1542 Zone192.valid6 Bundle0192.v6
private theorem check1542 : test 1542 Bundle0192.v6 (EdenMoment.prices 1542) pk1542.result = true := by decide +kernel
theorem ok1542 : Done EdenMoment.prices 1542 := ⟨Bundle0192.v6,pk1542,check1542⟩

private noncomputable def pk1543 : Packet EdenMoment.prices 1543 Bundle0192.v7 :=
  witness% EdenMoment.prices 1543 Zone192.valid7 Bundle0192.v7
private theorem check1543 : test 1543 Bundle0192.v7 (EdenMoment.prices 1543) pk1543.result = true := by decide +kernel
theorem ok1543 : Done EdenMoment.prices 1543 := ⟨Bundle0192.v7,pk1543,check1543⟩
theorem ready : Complete prices 1540 1544 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1540) (EdenMoment.single ok1541)) (EdenMoment.merge (EdenMoment.single ok1542) (EdenMoment.single ok1543)))
end TiltSeg0385
#print axioms TiltSeg0385.ready
